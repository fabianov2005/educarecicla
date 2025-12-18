// Exemplo de uso do padrão Builder para criação de DTOs

import '../../data/models/waste_material_dto.dart';
import '../../data/models/tutorial_dto.dart';
import '../../data/models/environmental_report_dto.dart';

void builderExample() {
  // Exemplo 1: Criando WasteMaterialDto usando Builder
  final wasteMaterialDto = WasteMaterialDtoBuilder()
      .withId('123')
      .withType('plastic_pet')
      .withName('Garrafa PET')
      .withDescription('Garrafa de plástico PET')
      .withConfidence(0.95)
      .withIdentifiedAt(DateTime.now().toIso8601String())
      .build();

  // Transformando DTO em entidade de negócio
  final wasteMaterial = wasteMaterialDto.toEntity();
  print('Material identificado: ${wasteMaterial.name}');

  // Exemplo 2: Criando TutorialDto usando Builder
  final tutorialDto = TutorialDtoBuilder()
      .withId('tutorial-001')
      .withTitle('Como fazer vaso com garrafa PET')
      .withDescription('Aprenda a transformar garrafas PET em vasos')
      .withContent('Conteúdo completo do tutorial...')
      .withCategory('DIY')
      .withEstimatedTime(30)
      .withDifficulty(2)
      .addMaterial('Garrafa PET')
      .addMaterial('Tesoura')
      .addMaterial('Terra')
      .addStep('Corte a garrafa ao meio')
      .addStep('Faça furos na parte inferior')
      .addStep('Adicione terra e plante')
      .withCreatedAt(DateTime.now().toIso8601String())
      .build();

  final tutorial = tutorialDto.toEntity();
  print('Tutorial: ${tutorial.title}');

  // Exemplo 3: Criando EnvironmentalImpactDto usando Builder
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
  print('Relatório da região: ${report.region}');
}

