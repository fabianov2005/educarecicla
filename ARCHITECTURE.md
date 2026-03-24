# Arquitetura do EducaRecicla

## Visão Geral

O projeto EducaRecicla segue uma arquitetura em camadas (Clean Architecture) com separação clara de responsabilidades, facilitando a manutenção, testabilidade e escalabilidade.

## Estrutura de Camadas

### 1. Domain (Camada de Domínio)
Contém a lógica de negócio pura, independente de frameworks e bibliotecas externas.

**Componentes:**
- **Entities**: Entidades de negócio imutáveis que representam os conceitos do domínio
- **Repositories**: Interfaces (contratos) que definem como os dados devem ser acessados
- **Use Cases**: Casos de uso que encapsulam a lógica de negócio específica

**Exemplo de Entity:**
```dart
class WasteMaterial extends Equatable {
  final String id;
  final MaterialType type;
  final String name;
  // ...
}
```

### 2. Data (Camada de Dados)
Responsável por implementar o acesso a dados, seja de fontes remotas (API) ou locais (banco de dados).

**Componentes:**
- **Models (DTOs)**: Objetos de Transferência de Dados com padrão Builder
- **Data Sources**: Implementações concretas de acesso a dados (Remote, Local)
- **Repository Implementations**: Implementações dos contratos definidos na camada Domain

**Padrão Builder nos DTOs:**
```dart
final dto = WasteMaterialDtoBuilder()
    .withId('123')
    .withType('plastic_pet')
    .withName('Garrafa PET')
    .withDescription('Descrição')
    .build();
```

### 3. Presentation (Camada de Apresentação)
Gerencia a interface do usuário e o estado da aplicação.

**Componentes:**
- **BLoC**: Gerenciamento de estado usando BLoC pattern
- **Pages**: Telas da aplicação
- **Widgets**: Componentes reutilizáveis da UI

## Padrões de Projeto Utilizados

### 1. Builder Pattern
Utilizado para criação de DTOs de forma fluente e legível.

**Vantagens:**
- Código mais legível
- Validação de campos obrigatórios no método `build()`
- Facilita criação de objetos complexos

**Exemplo:**
```dart
final tutorialDto = TutorialDtoBuilder()
    .withId('tutorial-001')
    .withTitle('Título')
    .withDescription('Descrição')
    .addMaterial('Material 1')
    .addStep('Passo 1')
    .build();
```

### 2. Repository Pattern
Abstrai o acesso a dados, permitindo trocar implementações sem afetar a lógica de negócio.

**Estrutura:**
- Interface na camada Domain
- Implementação na camada Data
- Uso através de Use Cases

### 3. BLoC Pattern
Gerencia o estado da aplicação de forma reativa e testável.

**Fluxo:**
1. Event é disparado pela UI
2. BLoC processa o evento
3. Estado é emitido
4. UI reage ao novo estado

### 4. Dependency Injection
Utiliza GetIt para injeção de dependências, facilitando testes e manutenção.

## Transformação DTO → Entity

Cada DTO possui um método `toEntity()` que transforma o objeto de transferência em uma entidade de negócio:

```dart
// DTO (Data Layer)
class WasteMaterialDto {
  final String type; // String simples
  
  WasteMaterial toEntity() {
    return WasteMaterial(
      type: _parseMaterialType(type), // Converte para enum
      // ...
    );
  }
}
```

## Fluxo de Dados

```
UI (Presentation)
    ↓ Event
BLoC
    ↓ Use Case
Repository Interface (Domain)
    ↓
Repository Implementation (Data)
    ↓
Data Source (Remote/Local)
    ↓ DTO
Model.toEntity()
    ↓ Entity
Use Case retorna Entity
    ↓
BLoC emite State
    ↓
UI atualiza
```

## Módulos Implementados

### 1. Reconhecimento de Resíduos
- Identificação via imagem (IA)
- Identificação via código de barras
- Feedback do usuário para melhoria do modelo

### 2. Instruções e Tutoriais
- Listagem de tutoriais por material
- Favoritar tutoriais
- Detalhes completos com passos e materiais

### 3. Análise Ambiental
- Relatórios baseados em localização
- Impacto positivo e negativo
- Taxa de reciclagem regional

### 4. Gamificação
- Desafios individuais e comunitários
- Sistema de pontos e badges
- Rankings locais e gerais

### 5. Comunidade
- Feed social
- Posts com imagens
- Sistema de likes e comentários

## Boas Práticas

1. **Imutabilidade**: Entities e DTOs são imutáveis
2. **Validação**: Builders validam campos obrigatórios
3. **Tratamento de Erros**: Uso de Result<T> para encapsular sucesso/erro
4. **Separação de Responsabilidades**: Cada camada tem uma responsabilidade única
5. **Testabilidade**: Arquitetura facilita criação de testes unitários e de integração

## Próximos Passos

- Implementar testes unitários
- Adicionar cache local
- Implementar offline-first
- Adicionar logging e monitoramento
- Implementar autenticação

