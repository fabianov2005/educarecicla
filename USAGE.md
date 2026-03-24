# Guia de Uso - EducaRecicla

## Instalação

1. Certifique-se de ter o Flutter instalado (versão 3.0.0 ou superior)
2. Execute no diretório do projeto:
```bash
flutter pub get
```

## Estrutura do Projeto

```
lib/
├── core/                    # Funcionalidades core
│   ├── constants/           # Constantes da aplicação
│   ├── errors/             # Classes de erro
│   ├── utils/              # Utilitários e extensions
│   ├── di/                 # Injeção de dependências
│   └── examples/           # Exemplos de uso
├── data/                   # Camada de dados
│   ├── datasources/        # Fontes de dados (API, Local)
│   ├── models/             # DTOs com Builder Pattern
│   └── repositories/       # Implementações dos repositórios
├── domain/                 # Camada de domínio
│   ├── entities/           # Entidades de negócio
│   ├── repositories/       # Contratos dos repositórios
│   └── usecases/          # Casos de uso
└── presentation/          # Camada de apresentação
    ├── bloc/               # Gerenciamento de estado (BLoC)
    ├── pages/              # Telas
    └── widgets/            # Widgets reutilizáveis
```

## Como Usar o Padrão Builder

### Exemplo 1: Criando um WasteMaterialDto

```dart
import 'package:educa_recicla/data/models/waste_material_dto.dart';

void exemplo() {
  // Usando o Builder Pattern
  final wasteMaterialDto = WasteMaterialDtoBuilder()
      .withId('123')
      .withType('plastic_pet')
      .withName('Garrafa PET')
      .withDescription('Garrafa de plástico PET reciclável')
      .withConfidence(0.95)
      .withIdentifiedAt(DateTime.now().toIso8601String())
      .build();

  // Transformando DTO em entidade de negócio
  final wasteMaterial = wasteMaterialDto.toEntity();
  
  print('Material: ${wasteMaterial.name}');
  print('Tipo: ${wasteMaterial.type}');
  print('Confiança: ${wasteMaterial.confidence}');
}
```

### Exemplo 2: Criando um TutorialDto

```dart
import 'package:educa_recicla/data/models/tutorial_dto.dart';

void exemplo() {
  final tutorialDto = TutorialDtoBuilder()
      .withId('tutorial-001')
      .withTitle('Como fazer vaso com garrafa PET')
      .withDescription('Aprenda a transformar garrafas PET em vasos decorativos')
      .withContent('Conteúdo completo do tutorial...')
      .withCategory('DIY')
      .withEstimatedTime(30)
      .withDifficulty(2)
      .addMaterial('Garrafa PET')
      .addMaterial('Tesoura')
      .addMaterial('Terra')
      .addMaterial('Sementes')
      .addStep('Corte a garrafa ao meio')
      .addStep('Faça furos na parte inferior para drenagem')
      .addStep('Adicione terra e plante suas sementes')
      .withCreatedAt(DateTime.now().toIso8601String())
      .build();

  final tutorial = tutorialDto.toEntity();
  
  print('Tutorial: ${tutorial.title}');
  print('Materiais necessários: ${tutorial.materials.join(", ")}');
  print('Passos: ${tutorial.steps.length}');
}
```

### Exemplo 3: Criando um EnvironmentalReportDto

```dart
import 'package:educa_recicla/data/models/environmental_report_dto.dart';

void exemplo() {
  // Criando impactos positivo e negativo
  final positiveImpact = EnvironmentalImpactDtoBuilder()
      .withCo2Saved(100.5)
      .withWaterSaved(500.0)
      .withEnergySaved(200.0)
      .withJobsCreated(10)
      .withWasteDiverted(1000.0)
      .build();

  final negativeImpact = EnvironmentalImpactDtoBuilder()
      .withCo2Saved(50.0)
      .withWaterSaved(200.0)
      .withEnergySaved(100.0)
      .withJobsCreated(0)
      .withWasteDiverted(500.0)
      .build();

  // Criando o relatório
  final reportDto = EnvironmentalReportDtoBuilder()
      .withId('report-001')
      .withRegion('São Paulo')
      .withLocation(-23.5505, -46.6333)
      .withPositiveImpact(positiveImpact)
      .withNegativeImpact(negativeImpact)
      .withRecyclingRate(45.5)
      .withReportDate(DateTime.now().toIso8601String())
      .build();

  final report = reportDto.toEntity();
  
  print('Região: ${report.region}');
  print('Taxa de reciclagem: ${report.recyclingRate}%');
  print('CO2 economizado: ${report.positiveImpact.co2Saved} kg');
}
```

## Usando BLoC para Gerenciamento de Estado

### Exemplo: Reconhecimento de Resíduos

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:educa_recicla/presentation/bloc/waste_recognition/waste_recognition_bloc.dart';

class WasteRecognitionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WasteRecognitionBloc(
        recognizeWaste: GetIt.instance<RecognizeWaste>(),
      ),
      child: BlocBuilder<WasteRecognitionBloc, WasteRecognitionState>(
        builder: (context, state) {
          if (state is WasteRecognitionLoading) {
            return CircularProgressIndicator();
          }
          
          if (state is WasteRecognitionSuccess) {
            return MaterialCard(material: state.material);
          }
          
          if (state is WasteRecognitionError) {
            return ErrorWidget(message: state.message);
          }
          
          return InitialWidget();
        },
      ),
    );
  }
  
  void recognizeImage(String imagePath) {
    context.read<WasteRecognitionBloc>()
        .add(RecognizeFromImage(imagePath));
  }
}
```

## Usando Use Cases

```dart
import 'package:educa_recicla/domain/usecases/recognize_waste.dart';
import 'package:educa_recicla/core/utils/result.dart';

void exemplo() async {
  final recognizeWaste = GetIt.instance<RecognizeWaste>();
  
  // Reconhecer de imagem
  final result = await recognizeWaste.fromImage('/path/to/image.jpg');
  
  result.when(
    success: (material) {
      print('Material identificado: ${material.name}');
      print('Tipo: ${material.type}');
    },
    error: (failure) {
      print('Erro: ${failure.message}');
    },
  );
  
  // Reconhecer de código de barras
  final barcodeResult = await recognizeWaste.fromBarcode('7891234567890');
  
  barcodeResult.when(
    success: (material) => print('Material: ${material.name}'),
    error: (failure) => print('Erro: ${failure.message}'),
  );
}
```

## Transformação DTO → Entity

Todos os DTOs possuem o método `toEntity()` que transforma o objeto de transferência em uma entidade de negócio:

```dart
// DTO (camada de dados)
final dto = WasteMaterialDtoBuilder()
    .withId('123')
    .withType('plastic_pet')
    .withName('Garrafa PET')
    .withDescription('Descrição')
    .build();

// Transformação para Entity (camada de domínio)
final entity = dto.toEntity();

// Agora você tem uma entidade de negócio pura
print(entity.type); // MaterialType.plasticPet (enum)
```

## Validação no Builder

Os builders validam campos obrigatórios no método `build()`:

```dart
try {
  final dto = WasteMaterialDtoBuilder()
      .withId('123')
      // Campos obrigatórios faltando: type, name, description
      .build(); // Lança ArgumentError
} catch (e) {
  print('Erro: $e'); // "id, type, name e description são obrigatórios"
}
```

## Próximos Passos

1. Implementar as telas de UI
2. Conectar com APIs reais
3. Adicionar testes unitários
4. Implementar cache local
5. Adicionar autenticação

