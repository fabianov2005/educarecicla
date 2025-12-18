# EducaRecicla

Aplicativo móvel para educação e engajamento em práticas de reciclagem e reaproveitamento de resíduos sólidos.

## 📱 Sobre o Projeto

O EducaRecicla é uma plataforma móvel projetada para ser um assistente pessoal de sustentabilidade, com funcionalidades de:

- **Reconhecimento de Resíduos**: Identificação de materiais através de IA e código de barras
- **Tutoriais**: Guias práticos de reciclagem e reaproveitamento
- **Análise Ambiental**: Relatórios de impacto baseados em localização
- **Gamificação**: Desafios, pontos, rankings e comunidade
- **Comunidade**: Feed social para compartilhamento de experiências

## 🏗️ Arquitetura

O projeto segue uma arquitetura em camadas (Clean Architecture) com separação de responsabilidades:

```
lib/
├── core/                    # Funcionalidades core e compartilhadas
│   ├── constants/           # Constantes da aplicação
│   ├── errors/             # Classes de erro
│   ├── network/            # Configuração de rede (Dio, interceptors)
│   ├── utils/              # Utilitários e extensions
│   └── di/                 # Injeção de dependências
├── data/                    # Camada de dados
│   ├── datasources/        # Fontes de dados (API, Local, SQLite)
│   ├── models/             # DTOs (Data Transfer Objects) com Builder Pattern
│   └── repositories/       # Implementações dos repositórios
├── domain/                  # Camada de domínio
│   ├── entities/           # Entidades de negócio
│   ├── repositories/        # Contratos dos repositórios
│   └── usecases/          # Casos de uso
└── presentation/            # Camada de apresentação
    ├── bloc/                # BLoC (gerenciamento de estado)
    ├── pages/               # Telas
    └── widgets/             # Widgets reutilizáveis
```

## 🛠️ Tecnologias Utilizadas

- **Flutter**: Framework multiplataforma
- **BLoC**: Gerenciamento de estado
- **GetIt**: Injeção de dependências
- **Dio**: Cliente HTTP
- **SQLite**: Banco de dados local
- **SharedPreferences**: Cache de autenticação
- **Mobile Scanner**: Scanner de código de barras
- **Image Picker**: Seleção de imagens

## 📋 Pré-requisitos

- Flutter SDK 3.0.0 ou superior
- Dart SDK 3.0.0 ou superior
- Android Studio / VS Code
- Emulador ou dispositivo físico

## 🚀 Como Executar

1. **Clone o repositório**
```bash
git clone <url-do-repositorio>
cd Sistema-EducaRecicla
```

2. **Instale as dependências**
```bash
flutter pub get
```

3. **Execute a aplicação**
```bash
flutter run
```

## 🧪 Testes

Execute os testes unitários:
```bash
flutter test
```

## 📦 Build

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## 📚 Documentação

- [Arquitetura](ARCHITECTURE.md) - Detalhes sobre a arquitetura do projeto
- [Guia de Uso](USAGE.md) - Como usar os padrões e funcionalidades
- [Resumo da Implementação](IMPLEMENTATION_SUMMARY.md) - Funcionalidades implementadas

## 🎯 Padrões de Projeto

- **Builder Pattern**: Para criação de DTOs
- **Repository Pattern**: Para abstração de acesso a dados
- **BLoC Pattern**: Para gerenciamento de estado
- **Dependency Injection**: Usando GetIt

## 📝 Licença

Este projeto está sob a licença MIT. Veja o arquivo LICENSE para mais detalhes.

## 👥 Contribuindo

Contribuições são bem-vindas! Por favor, abra uma issue ou pull request.

## 📧 Contato

Para dúvidas ou sugestões, abra uma issue no repositório.

---

Desenvolvido com ❤️ para um planeta mais sustentável
