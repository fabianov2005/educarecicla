package com.educarecicla.modules.ai.application.services;

import lombok.extern.slf4j.Slf4j;
import org.opencv.core.*;
import org.opencv.dnn.Dnn;
import org.opencv.dnn.Net;
import org.opencv.imgcodecs.Imgcodecs;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import javax.annotation.PostConstruct;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.*;
import java.util.stream.Collectors;

/**
 * VisionService — YOLO + Gemini pipeline
 *
 * Flow:
 * 1. Decode image with OpenCV
 * 2. Run YOLOv4 inference → collect ALL detections above threshold
 * 3. Deduplicate by label, keep highest confidence per label
 * 4. Batched Gemini call: send all labels → receive 3 reuse tips per label
 * 5. Return structured response with per-detection tips
 */
@Service
@Slf4j
public class VisionService {

    @Autowired
    private GeminiService geminiService;

    @Value("${yolo.weights-path:models/yolov4.weights}")
    private String weightsPath;

    @Value("${yolo.config-path:models/yolov4.cfg}")
    private String configPath;

    @Value("${yolo.names-path:models/coco.names}")
    private String namesPath;

    @Value("${yolo.confidence-threshold:0.5}")
    private float confidenceThreshold;

    private Net yoloNet;
    private List<String> classNames;
    private boolean modelLoaded = false;

    // -------------------------------------------------------------------------
    // Fallback reuse tips (used when Gemini is unavailable)
    // -------------------------------------------------------------------------
    private static final Map<String, List<String>> FALLBACK_TIPS = new LinkedHashMap<>();

    static {
        FALLBACK_TIPS.put("bottle", Arrays.asList(
                "Transforme em vaso de plantas cortando a parte superior.",
                "Use como porta-canetas ou organizador de mesa.",
                "Encha com areia e use como peso de porta."));
        FALLBACK_TIPS.put("cup", Arrays.asList(
                "Lave e reutilize como copo de escova de dentes.",
                "Use como mini-vaso para mudas de plantas.",
                "Sirva de porta-lápis na mesa de estudos."));
        FALLBACK_TIPS.put("cell phone", Arrays.asList(
                "Doe para programas de reciclagem de eletrônicos.",
                "Use como câmera de segurança com apps de monitoramento.",
                "Transforme em media center para a cozinha."));
        FALLBACK_TIPS.put("book", Arrays.asList(
                "Doe para bibliotecas comunitárias ou escolas.",
                "Transforme em arte decorativa upcycling.",
                "Use para troca em sebos e feiras de livros."));
        FALLBACK_TIPS.put("plastic bag", Arrays.asList(
                "Reutilize como saco de lixo.",
                "Junte e leve a pontos de coleta específicos de plástico.",
                "Use como proteção de embrulho em mudanças."));
    }

    private static final List<String> DEFAULT_TIPS = Arrays.asList(
            "Verifique o símbolo de reciclagem no produto.",
            "Limpe antes de descartar no ponto de coleta correto.",
            "Consulte a prefeitura local sobre coleta seletiva.");

    // -------------------------------------------------------------------------
    // Lifecycle
    // -------------------------------------------------------------------------

    @PostConstruct
    public void init() {
        try {
            nu.pattern.OpenCV.loadLocally();
            log.info("OpenCV loaded: {}", Core.VERSION);

            File weights = new File(weightsPath);
            File config = new File(configPath);
            File names = new File(namesPath);

            if (!weights.exists() || !config.exists() || !names.exists()) {
                log.warn("YOLO model files not found — service will use fallback mode.");
                log.warn("  weights → {}", weights.getAbsolutePath());
                log.warn("  config  → {}", config.getAbsolutePath());
                log.warn("  names   → {}", names.getAbsolutePath());
                return;
            }

            yoloNet = Dnn.readNetFromDarknet(configPath, weightsPath);
            classNames = Files.readAllLines(Path.of(namesPath));
            modelLoaded = true;
            log.info("YOLOv4 loaded successfully. Classes: {}", classNames.size());

        } catch (Exception e) {
            log.error("Failed to initialize VisionService", e);
        }
    }

    // -------------------------------------------------------------------------
    // Public API
    // -------------------------------------------------------------------------

    public Map<String, Object> identifyMaterial(MultipartFile file) {
        log.info("Processing image: {} ({} bytes)", file.getOriginalFilename(), file.getSize());

        if (!modelLoaded) {
            return buildFallbackResponse();
        }
        try {
            return runPipeline(file);
        } catch (Exception e) {
            log.error("Pipeline failed", e);
            return buildFallbackResponse();
        }
    }

    // -------------------------------------------------------------------------
    // Pipeline
    // -------------------------------------------------------------------------

    private Map<String, Object> runPipeline(MultipartFile file) throws IOException {

        /* 1 — Decode image */
        MatOfByte mob = new MatOfByte(file.getBytes());
        Mat frame = Imgcodecs.imdecode(mob, Imgcodecs.IMREAD_COLOR);
        if (frame.empty())
            throw new IOException("OpenCV could not decode the image.");

        /* 2 — YOLO inference */
        Mat blob = Dnn.blobFromImage(frame, 1.0 / 255.0, new Size(416, 416),
                new Scalar(0, 0, 0), true, false);
        yoloNet.setInput(blob);
        List<Mat> outputs = new ArrayList<>();
        yoloNet.forward(outputs, yoloNet.getUnconnectedOutLayersNames());

        /* 3 — Parse & deduplicate by label (keep highest confidence per label) */
        List<DetectionResult> raw = parseDetections(outputs);
        Map<String, DetectionResult> best = new LinkedHashMap<>();
        for (DetectionResult d : raw) {
            best.merge(d.label, d, (a, b) -> a.confidence >= b.confidence ? a : b);
        }
        List<DetectionResult> detections = new ArrayList<>(best.values());
        detections.sort(Comparator.comparingDouble((DetectionResult d) -> d.confidence).reversed());

        if (detections.isEmpty())
            return buildNoDetectionResponse();

        /* 4 — Gemini: batched call for all labels */
        List<String> labels = detections.stream().map(d -> d.label).collect(Collectors.toList());
        Map<String, List<String>> geminiTips = geminiService.getSuggestionsForAll(labels);
        log.info("Gemini returned tips for {} labels", geminiTips.size());

        /* 5 — Build response */
        DetectionResult primary = detections.get(0);

        // Per-detection objects with individual suggestions
        List<Map<String, Object>> detectionList = detections.stream().map(d -> {
            Map<String, Object> entry = new LinkedHashMap<>();
            entry.put("label", d.label);
            entry.put("category", mapToCategory(d.label));
            entry.put("confidence", Math.round(d.confidence * 100.0) / 100.0);
            entry.put("suggestions", geminiTips.getOrDefault(d.label, getFallbackTips(d.label)));
            return entry;
        }).collect(Collectors.toList());

        Map<String, Object> result = new LinkedHashMap<>();
        // Top-level: primary detection (for backwards compatibility with older clients)
        result.put("material", primary.label);
        result.put("category", mapToCategory(primary.label));
        result.put("confidence", Math.round(primary.confidence * 100.0) / 100.0);
        result.put("suggestion", geminiTips.getOrDefault(primary.label, getFallbackTips(primary.label))
                .stream().findFirst().orElse(DEFAULT_TIPS.get(0)));
        result.put("reuseSuggestions", geminiTips.getOrDefault(primary.label, getFallbackTips(primary.label)));
        // All detections with per-object suggestions
        result.put("detections", detectionList);
        result.put("totalFound", detections.size());
        result.put("source", geminiTips.isEmpty() ? "yolov4-fallback-tips" : "yolov4-gemini");
        return result;
    }

    // -------------------------------------------------------------------------
    // YOLO parsing
    // -------------------------------------------------------------------------

    private List<DetectionResult> parseDetections(List<Mat> outputs) {
        List<DetectionResult> results = new ArrayList<>();
        for (Mat output : outputs) {
            for (int i = 0; i < output.rows(); i++) {
                Mat row = output.row(i);
                Mat scores = row.colRange(5, output.cols());
                Core.MinMaxLocResult mm = Core.minMaxLoc(scores);
                if (mm.maxVal > confidenceThreshold) {
                    int classId = (int) mm.maxLoc.x;
                    String label = (classId < classNames.size()) ? classNames.get(classId) : "unknown";
                    results.add(new DetectionResult(label, (float) mm.maxVal));
                }
            }
        }
        return results;
    }

    // -------------------------------------------------------------------------
    // Helpers
    // -------------------------------------------------------------------------

    private String mapToCategory(String label) {
        label = label.toLowerCase();
        if (label.contains("bottle") || label.contains("cup") || label.contains("bag"))
            return "Plástico";
        if (label.contains("glass"))
            return "Vidro";
        if (label.contains("can") || label.contains("fork") || label.contains("knife") || label.contains("scissors"))
            return "Metal";
        if (label.contains("book") || label.contains("paper"))
            return "Papel";
        if (label.contains("banana") || label.contains("apple") || label.contains("orange")
                || label.contains("broccoli"))
            return "Orgânico";
        if (label.contains("laptop") || label.contains("phone") || label.contains("tv") || label.contains("keyboard")
                || label.contains("mouse"))
            return "Eletrônico";
        if (label.contains("chair") || label.contains("couch") || label.contains("bed") || label.contains("table"))
            return "Móvel";
        return "Material Geral";
    }

    private List<String> getFallbackTips(String label) {
        String lower = label.toLowerCase();
        return FALLBACK_TIPS.entrySet().stream()
                .filter(e -> lower.contains(e.getKey()))
                .findFirst()
                .map(Map.Entry::getValue)
                .orElse(DEFAULT_TIPS);
    }

    private Map<String, Object> buildFallbackResponse() {
        Map<String, Object> result = new LinkedHashMap<>();
        result.put("material", "Garrafa PET (simulado)");
        result.put("category", "Plástico");
        result.put("confidence", 0.0);
        result.put("suggestion", FALLBACK_TIPS.get("bottle").get(0));
        result.put("reuseSuggestions", FALLBACK_TIPS.get("bottle"));
        result.put("detections", Collections.emptyList());
        result.put("totalFound", 0);
        result.put("source", "mock-fallback");
        result.put("warning", "Modelo YOLO não encontrado. Coloque os arquivos em: " + weightsPath);
        return result;
    }

    private Map<String, Object> buildNoDetectionResponse() {
        Map<String, Object> result = new LinkedHashMap<>();
        result.put("material", "Nenhum objeto detectado");
        result.put("category", "Desconhecido");
        result.put("confidence", 0.0);
        result.put("suggestion", DEFAULT_TIPS.get(0));
        result.put("reuseSuggestions", DEFAULT_TIPS);
        result.put("detections", Collections.emptyList());
        result.put("totalFound", 0);
        result.put("source", "yolov4-opencv-dnn");
        return result;
    }

    // -------------------------------------------------------------------------
    // Internal DTO (Java 11 compatible)
    // -------------------------------------------------------------------------
    private static class DetectionResult {
        final String label;
        final float confidence;

        DetectionResult(String label, float confidence) {
            this.label = label;
            this.confidence = confidence;
        }
    }
}
