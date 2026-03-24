import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { HttpClient, HttpEventType } from '@angular/common/http';

interface YoloResult {
  material: string;
  category: string;
  confidence: number;
  reuseSuggestions: string[];
  allDetections: string[];
  source: string;
  warning?: string;
}

@Component({
  selector: 'app-recognition',
  standalone: true,
  imports: [CommonModule],
  template: `
    <div class="recognition-container">
      <div class="page-header">
        <h1>🔍 Identificar Resíduo com IA</h1>
        <p>Envie uma foto para o modelo <strong>YOLOv4</strong> identificar o material e sugerir formas de reaproveitamento.</p>
      </div>

      <!-- Upload Area -->
      <div class="upload-area" (click)="fileInput.click()" [class.has-image]="selectedImage">
        <ng-container *ngIf="!selectedImage">
          <div class="upload-icon">📷</div>
          <p>Clique para selecionar ou tirar foto</p>
          <small>JPG, PNG, WEBP</small>
        </ng-container>
        <img *ngIf="selectedImage" [src]="selectedImage" class="preview" alt="Pré-visualização da imagem">
      </div>
      <input #fileInput type="file" accept="image/*" capture="environment" style="display:none" (change)="onFileSelected($event)">

      <!-- Actions -->
      <div class="actions">
        <button class="btn-secondary" (click)="reset()" *ngIf="selectedImage">
          🔄 Nova Imagem
        </button>
        <button class="btn-primary" (click)="identify()" [disabled]="!selectedFile || loading">
          <span *ngIf="!loading">🤖 Identificar Material</span>
          <span *ngIf="loading">Analisando... {{ uploadProgress }}%</span>
        </button>
      </div>

      <!-- Progress Bar -->
      <div *ngIf="loading" class="progress-bar-wrapper">
        <div class="progress-bar" [style.width.%]="uploadProgress"></div>
      </div>

      <!-- Error -->
      <div *ngIf="error" class="error-card">
        ⚠️ {{ error }}
      </div>

      <!-- Result Card -->
      <div *ngIf="result" class="result-card">
        <div class="result-header">
          <div class="result-icon">♻️</div>
          <div>
            <h2>{{ result.material }}</h2>
            <span class="badge" [class]="getCategoryClass(result.category)">{{ result.category }}</span>
            <span class="badge badge-source">{{ result.source }}</span>
          </div>
        </div>

        <!-- Confidence Bar -->
        <div class="confidence-section">
          <label>Confiança do Modelo</label>
          <div class="confidence-bar-wrapper">
            <div class="confidence-bar" [style.width.%]="result.confidence * 100" [class]="getConfidenceClass(result.confidence)">
              {{ (result.confidence * 100).toFixed(1) }}%
            </div>
          </div>
        </div>

        <!-- Warning (fallback mode) -->
        <div *ngIf="result.warning" class="warning-box">
          ℹ️ {{ result.warning }}
        </div>

        <!-- Reuse Suggestions -->
        <div class="reuse-section">
          <h3>💡 Sugestões de Reaproveitamento</h3>
          <ul class="suggestions-list">
            <li *ngFor="let tip of result.reuseSuggestions">
              <span class="tip-icon">✅</span> {{ tip }}
            </li>
          </ul>
        </div>

        <!-- All Detections -->
        <div *ngIf="result.allDetections && result.allDetections.length > 1" class="detections-section">
          <h3>🔎 Outras Detecções</h3>
          <div class="detection-tags">
            <span *ngFor="let det of result.allDetections" class="tag">{{ det }}</span>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    :host { display: block; }

    .recognition-container {
      max-width: 680px;
      margin: 2rem auto;
      padding: 0 1rem;
      font-family: 'Inter', sans-serif;
    }

    .page-header {
      text-align: center;
      margin-bottom: 2rem;
    }
    .page-header h1 { font-size: 1.8rem; color: #1b5e20; margin: 0 0 0.5rem; }
    .page-header p { color: #555; margin: 0; }

    .upload-area {
      border: 2.5px dashed #4caf50;
      border-radius: 16px;
      padding: 3rem 2rem;
      text-align: center;
      cursor: pointer;
      background: #f1f8e9;
      transition: all 0.2s ease;
      margin-bottom: 1.5rem;
    }
    .upload-area:hover { border-color: #2e7d32; background: #e8f5e9; }
    .upload-area.has-image { padding: 0.5rem; background: #fff; }
    .upload-icon { font-size: 3rem; margin-bottom: 0.5rem; }
    .upload-area p { color: #388e3c; font-weight: 600; margin: 0; }
    .upload-area small { color: #777; }

    .preview {
      max-width: 100%;
      max-height: 320px;
      border-radius: 12px;
      object-fit: contain;
      display: block;
      margin: 0 auto;
    }

    .actions {
      display: flex;
      gap: 1rem;
      justify-content: center;
      margin-bottom: 1rem;
    }

    .btn-primary {
      background: linear-gradient(135deg, #2e7d32, #4caf50);
      color: white;
      border: none;
      padding: 0.9rem 2rem;
      border-radius: 8px;
      font-weight: 700;
      font-size: 1rem;
      cursor: pointer;
      transition: opacity 0.2s;
      min-width: 200px;
    }
    .btn-primary:disabled { opacity: 0.6; cursor: not-allowed; }
    .btn-primary:not(:disabled):hover { opacity: 0.9; }

    .btn-secondary {
      background: #efefef;
      color: #333;
      border: 1px solid #ccc;
      padding: 0.9rem 1.5rem;
      border-radius: 8px;
      font-weight: 600;
      cursor: pointer;
    }
    .btn-secondary:hover { background: #e0e0e0; }

    .progress-bar-wrapper {
      background: #e0e0e0;
      border-radius: 8px;
      height: 8px;
      overflow: hidden;
      margin-bottom: 1.5rem;
    }
    .progress-bar {
      height: 100%;
      background: linear-gradient(90deg, #4caf50, #81c784);
      transition: width 0.3s ease;
      border-radius: 8px;
    }

    .error-card {
      background: #ffebee;
      border: 1px solid #ef9a9a;
      border-radius: 8px;
      padding: 1rem 1.5rem;
      color: #b71c1c;
      margin-bottom: 1rem;
    }

    .result-card {
      background: white;
      border: 1px solid #c8e6c9;
      border-radius: 16px;
      padding: 1.5rem;
      box-shadow: 0 4px 20px rgba(46,125,50,0.08);
      animation: fadeIn 0.4s ease;
    }

    @keyframes fadeIn { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: translateY(0); } }

    .result-header {
      display: flex;
      align-items: center;
      gap: 1rem;
      margin-bottom: 1.5rem;
    }
    .result-icon { font-size: 2.5rem; }
    .result-header h2 { margin: 0 0 0.4rem; color: #1b5e20; font-size: 1.4rem; }

    .badge {
      display: inline-block;
      padding: 0.2rem 0.7rem;
      border-radius: 20px;
      font-size: 0.75rem;
      font-weight: 700;
      margin-right: 0.4rem;
    }
    .badge-plastico  { background: #e3f2fd; color: #0d47a1; }
    .badge-vidro     { background: #e8f5e9; color: #1b5e20; }
    .badge-metal     { background: #fff3e0; color: #e65100; }
    .badge-papel     { background: #fce4ec; color: #880e4f; }
    .badge-organico  { background: #f1f8e9; color: #33691e; }
    .badge-eletronico { background: #ede7f6; color: #4527a0; }
    .badge-default   { background: #f5f5f5; color: #616161; }
    .badge-source    { background: #e0f7fa; color: #006064; }

    .confidence-section { margin-bottom: 1.5rem; }
    .confidence-section label { font-size: 0.85rem; color: #555; font-weight: 600; display: block; margin-bottom: 0.5rem; }
    .confidence-bar-wrapper { background: #e0e0e0; border-radius: 8px; height: 24px; overflow: hidden; }
    .confidence-bar {
      height: 100%;
      border-radius: 8px;
      display: flex;
      align-items: center;
      justify-content: flex-end;
      padding-right: 0.5rem;
      font-size: 0.8rem;
      font-weight: 700;
      color: white;
      transition: width 1s ease;
    }
    .conf-high   { background: linear-gradient(90deg, #388e3c, #66bb6a); }
    .conf-medium { background: linear-gradient(90deg, #f57c00, #ffa726); }
    .conf-low    { background: linear-gradient(90deg, #c62828, #ef5350); }

    .warning-box {
      background: #fff8e1;
      border: 1px solid #ffe082;
      border-radius: 8px;
      padding: 0.8rem 1rem;
      color: #5d4037;
      font-size: 0.85rem;
      margin-bottom: 1.5rem;
    }

    .reuse-section h3, .detections-section h3 {
      font-size: 1rem;
      color: #2e7d32;
      margin: 0 0 0.8rem;
    }
    .suggestions-list { list-style: none; padding: 0; margin: 0; }
    .suggestions-list li {
      padding: 0.6rem 0;
      border-bottom: 1px solid #f0f0f0;
      color: #333;
      font-size: 0.95rem;
      display: flex;
      gap: 0.5rem;
    }
    .suggestions-list li:last-child { border-bottom: none; }
    .tip-icon { flex-shrink: 0; }

    .detections-section { margin-top: 1.5rem; }
    .detection-tags { display: flex; flex-wrap: wrap; gap: 0.5rem; }
    .tag {
      background: #f5f5f5;
      border: 1px solid #e0e0e0;
      border-radius: 20px;
      padding: 0.3rem 0.8rem;
      font-size: 0.8rem;
      color: #555;
    }
  `]
})
export class RecognitionComponent {
  selectedImage: string | null = null;
  selectedFile: File | null = null;
  loading = false;
  uploadProgress = 0;
  result: YoloResult | null = null;
  error: string | null = null;

  private readonly API_URL = 'http://localhost:8080/api/ai/identify';

  constructor(private http: HttpClient) { }

  onFileSelected(event: any) {
    const file: File = event.target.files[0];
    if (!file) return;

    this.selectedFile = file;
    this.result = null;
    this.error = null;

    const reader = new FileReader();
    reader.onload = (e: any) => this.selectedImage = e.target.result;
    reader.readAsDataURL(file);
  }

  identify() {
    if (!this.selectedFile) return;

    this.loading = true;
    this.uploadProgress = 0;
    this.result = null;
    this.error = null;

    const formData = new FormData();
    formData.append('image', this.selectedFile, this.selectedFile.name);

    this.http.post<YoloResult>(this.API_URL, formData, {
      reportProgress: true,
      observe: 'events'
    }).subscribe({
      next: (event) => {
        if (event.type === HttpEventType.UploadProgress && event.total) {
          this.uploadProgress = Math.round(100 * event.loaded / event.total);
        } else if (event.type === HttpEventType.Response) {
          this.result = event.body!;
          this.loading = false;
          this.uploadProgress = 100;
        }
      },
      error: (err) => {
        this.error = 'Erro ao comunicar com a API. Verifique se o backend está rodando.';
        this.loading = false;
        console.error(err);
      }
    });
  }

  reset() {
    this.selectedImage = null;
    this.selectedFile = null;
    this.result = null;
    this.error = null;
    this.uploadProgress = 0;
  }

  getCategoryClass(category: string): string {
    const map: Record<string, string> = {
      'Plástico': 'badge-plastico',
      'Vidro': 'badge-vidro',
      'Metal': 'badge-metal',
      'Papel': 'badge-papel',
      'Orgânico': 'badge-organico',
      'Eletrônico': 'badge-eletronico',
    };
    return 'badge ' + (map[category] ?? 'badge-default');
  }

  getConfidenceClass(conf: number): string {
    if (conf >= 0.7) return 'confidence-bar conf-high';
    if (conf >= 0.4) return 'confidence-bar conf-medium';
    return 'confidence-bar conf-low';
  }
}
