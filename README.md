# EducaRecicla

Plataforma de educação ambiental que combina inteligência artificial, gamificação e comunidade para transformar a forma como as pessoas interagem com resíduos sólidos. O sistema identifica materiais recicláveis via câmera, sugere formas de reaproveitamento, exibe impacto ambiental localizado e engaja usuários por meio de desafios e rankings.

---

## Sumário

1. [Visão Geral](#visão-geral)
2. [Funcionalidades](#funcionalidades)
3. [Tecnologias](#tecnologias)
4. [Arquitetura](#arquitetura)
5. [Estrutura de Pastas](#estrutura-de-pastas)
6. [API — Endpoints](#api--endpoints)
7. [Variáveis de Ambiente](#variáveis-de-ambiente)
8. [Como Rodar Localmente](#como-rodar-localmente)
9. [Como Rodar em Cloud](#como-rodar-em-cloud)

---

## Visão Geral

O EducaRecicla é um monorepo com três aplicações independentes:

| Aplicação | Tecnologia | Porta padrão |
|---|---|---|
| Backend API REST | Spring Boot 2.7 (Java 11) | 8080 |
| Frontend Web | Angular 21 | 4200 (dev) / 80 (prod) |
| App Mobile | Flutter 3 | — |

---

## Funcionalidades

### Reconhecimento de Materiais (IA)
- Envio de imagem via câmera ou galeria
- Detecção de objetos com YOLOv4 + OpenCV
- Enriquecimento com sugestões de reaproveitamento em português via Google Gemini 1.5 Flash
- Retorna: material detectado, categoria, nível de confiança e dicas de reuso

### Autenticação
- Cadastro e login com JWT (Bearer Token)
- Senhas criptografadas com BCrypt
- Token com validade de 24 horas

### Conteúdo Educativo
- Listagem de tutoriais e guias por categoria
- Categorias pré-cadastradas: Plástico, Compostagem, Energia

### Comunidade (Feed Social)
- Publicação de posts com imagem
- Listagem de posts ordenados por data

### Gamificação
- Sistema de pontos e níveis (100 pontos = 1 nível)
- Leaderboard com top 10 usuários
- Adição de pontos por ações realizadas

### Análise de Impacto Ambiental
- Relatório personalizado por localização (via Nominatim/OpenStreetMap)
- Dados: taxa de reciclagem, volume de lixo, CO₂ evitado, empregos gerados

### Leitura de QR Code / Código de Barras
- Escaneamento via câmera no frontend web (ZXing)

---

## Tecnologias

### Backend
- Java 11 / Spring Boot 2.7.18
- Spring Security + JWT (JJWT 0.11.5)
- Spring Data JPA + Hibernate
- OpenCV 4.7.0 (processamento de imagem / YOLOv4)
- Google Gemini API (gemini-1.5-flash)
- PostgreSQL 15 (produção) / H2 (desenvolvimento local)
- Lombok
- Maven

### Frontend Web
- Angular 21.2 (Standalone Components)
- TypeScript 5.9
- RxJS 7.8
- ZXing (leitura de QR Code / código de barras)
- Nginx Alpine (servidor em produção)

### App Mobile
- Flutter 3 / Dart
- http (requisições REST)
- image_picker (câmera e galeria)
- go_router (navegação)
- shared_preferences (armazenamento local do token)
- google_fonts

### Infraestrutura
- Docker + Docker Compose
- PostgreSQL 15
- Nginx Alpine

---

## Arquitetura

O backend segue uma arquitetura modular inspirada em DDD (Domain-Driven Design), com três camadas por módulo:

```
domain/          → Entidades JPA e interfaces de repositório
application/     → DTOs e serviços de negócio
infrastructure/  → Controllers REST, repositórios JPA, segurança
```

Há 6 módulos independentes:

| Módulo | Responsabilidade |
|---|---|
| `auth` | Autenticação, registro, JWT |
| `content` | Tutoriais e categorias educativas |
| `community` | Feed social de posts |
| `ai` | Pipeline YOLOv4 + Gemini |
| `gamification` | Pontos, níveis, leaderboard |
| `location` | Relatório de impacto ambiental |

### Fluxo de Identificação de Materiais

```
Usuário envia imagem
       ↓
POST /api/ai/identify
       ↓
OpenCV decodifica a imagem
       ↓
YOLOv4 detecta objetos (threshold: 0.45)
       ↓
Gemini API → 3 dicas de reuso por material (em português)
       ↓
Resposta: { material, categoria, confiança, sugestões, detecções }
```

### Segurança

- Todas as rotas exigem JWT, exceto `/api/auth/**` e `/api/test/**`
- CORS habilitado para todas as origens (`*`)
- Sessão stateless (sem estado no servidor)

---

## Estrutura de Pastas

```
educarecicla/
├── backend-springboot/
│   ├── src/main/java/com/educarecicla/
│   │   ├── modules/
│   │   │   ├── auth/
│   │   │   ├── content/
│   │   │   ├── community/
│   │   │   ├── ai/
│   │   │   ├── gamification/
│   │   │   └── location/
│   │   └── EducareciclaApplication.java
│   ├── src/main/resources/
│   │   ├── application.properties
│   │   └── data.sql
│   ├── models/
│   │   ├── yolov4.weights
│   │   ├── yolov4.cfg
│   │   └── coco.names
│   ├── pom.xml
│   └── Dockerfile
│
├── frontend-angular/
│   ├── src/app/
│   │   ├── core/          (guards, interceptors, services)
│   │   ├── features/      (ai, auth, barcode, community, content, gamification, location)
│   │   └── shared/
│   ├── nginx.conf
│   ├── package.json
│   └── Dockerfile
│
├── mobile-flutter/
│   ├── lib/
│   │   ├── screens/
│   │   ├── services/
│   │   ├── main.dart
│   │   └── router.dart
│   └── pubspec.yaml
│
└── docker-compose.yml
```

---

## API — Endpoints

Todos os endpoints (exceto auth) exigem o header:
```
Authorization: Bearer <token>
```

### Autenticação
| Método | Rota | Descrição |
|---|---|---|
| POST | `/api/auth/signup` | Cadastro de usuário |
| POST | `/api/auth/signin` | Login — retorna JWT |

### IA
| Método | Rota | Descrição |
|---|---|---|
| POST | `/api/ai/identify` | Identifica material em imagem (multipart `image`) |

### Conteúdo
| Método | Rota | Descrição |
|---|---|---|
| GET | `/api/contents` | Lista todos os conteúdos |
| GET | `/api/contents/categories` | Lista categorias |
| POST | `/api/contents` | Cria novo conteúdo |

### Comunidade
| Método | Rota | Descrição |
|---|---|---|
| GET | `/api/community/posts` | Lista posts (ordenado por data) |
| POST | `/api/community/posts` | Cria post com imagem |

### Gamificação
| Método | Rota | Descrição |
|---|---|---|
| GET | `/api/gamification/progress` | Progresso do usuário (pontos/nível) |
| POST | `/api/gamification/add-points` | Adiciona pontos |
| GET | `/api/gamification/leaderboard` | Top 10 usuários |

### Localização
| Método | Rota | Descrição |
|---|---|---|
| GET | `/api/location/impact-report` | Relatório de impacto ambiental por localização |

---

## Variáveis de Ambiente

### Obrigatória
| Variável | Descrição |
|---|---|
| `GEMINI_API_KEY` | Chave da API Google Gemini (obter em [aistudio.google.com](https://aistudio.google.com)) |

### Banco de Dados (com defaults para dev local)
| Variável | Default (dev) | Produção |
|---|---|---|
| `SPRING_DATASOURCE_URL` | `jdbc:h2:mem:educarecicladb` | `jdbc:postgresql://db:5432/educarecicla` |
| `SPRING_DATASOURCE_DRIVER` | `org.h2.Driver` | `org.postgresql.Driver` |
| `SPRING_DATASOURCE_USERNAME` | `sa` | `user` |
| `SPRING_DATASOURCE_PASSWORD` | `password` | `password` |
| `SPRING_JPA_DIALECT` | `org.hibernate.dialect.H2Dialect` | `org.hibernate.dialect.PostgreSQLDialect` |

### Modelos YOLO (com defaults)
| Variável | Default |
|---|---|
| `YOLO_WEIGHTS_PATH` | `models/yolov4.weights` |
| `YOLO_CONFIG_PATH` | `models/yolov4.cfg` |
| `YOLO_NAMES_PATH` | `models/coco.names` |
| `YOLO_CONFIDENCE` | `0.5` |

---

## Como Rodar Localmente

### Pré-requisitos
- Java 11+
- Maven 3.8+
- Node.js 20+ e npm
- Flutter 3.0+ (apenas para o app mobile)
- Docker e Docker Compose (opcional, para rodar tudo junto)

### Opção 1 — Docker Compose (recomendado)

Sobe o banco PostgreSQL, o backend e o frontend em um único comando.

1. Crie um arquivo `.env` na raiz do projeto:
```env
GEMINI_API_KEY=sua_chave_aqui
```

2. Certifique-se de que os modelos YOLOv4 estão em `backend-springboot/models/`:
   - `yolov4.weights` — [download](https://github.com/AlexeyAB/darknet/releases/download/darknet_yolo_v3_optimal/yolov4.weights)
   - `yolov4.cfg` — já incluso no repositório
   - `coco.names` — já incluso no repositório

3. Suba os serviços:
```bash
docker-compose up --build
```

4. Acesse:
   - Frontend: http://localhost
   - Backend API: http://localhost:8080
   - H2 Console (não disponível no modo Docker/PostgreSQL)

### Opção 2 — Sem Docker

#### Backend

```bash
cd backend-springboot
# Sem GEMINI_API_KEY, as sugestões de reuso serão omitidas
export GEMINI_API_KEY=sua_chave_aqui
mvn spring-boot:run
```

O backend sobe na porta `8080` usando H2 em memória.
Console H2 disponível em: http://localhost:8080/h2-console
- JDBC URL: `jdbc:h2:mem:educarecicladb`
- Usuário: `sa` / Senha: `password`

#### Frontend Web

```bash
cd frontend-angular
npm install
npm start
```

Acesse em: http://localhost:4200

#### App Mobile

```bash
cd mobile-flutter
flutter pub get
flutter run
```

Certifique-se de que o backend está rodando e ajuste a URL base da API em `lib/services/api_service.dart` se necessário.

---

## Como Rodar em Cloud

### Opção 1 — Qualquer VPS (AWS EC2, GCP Compute Engine, DigitalOcean, etc.)

Qualquer servidor Linux com Docker instalado consegue rodar o projeto com Docker Compose.

1. Provisione uma instância (recomendado: 2 vCPU, 4 GB RAM mínimo por causa do YOLOv4)

2. Instale Docker e Docker Compose:
```bash
curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker $USER
```

3. Clone o repositório e configure as variáveis:
```bash
git clone <url-do-repositorio>
cd educarecicla
echo "GEMINI_API_KEY=sua_chave_aqui" > .env
```

4. Copie os modelos YOLOv4 para `backend-springboot/models/` (ou monte via volume externo)

5. Suba os serviços:
```bash
docker-compose up -d --build
```

6. Configure o firewall para liberar as portas `80` (frontend) e `8080` (API), ou use um reverse proxy (Nginx/Traefik) com HTTPS.

### Opção 2 — AWS ECS / Google Cloud Run / Azure Container Apps

Para ambientes de container gerenciado, cada serviço deve ser publicado como imagem Docker separada.

#### Build e push das imagens

```bash
# Backend
docker build -t educarecicla-backend ./backend-springboot
docker tag educarecicla-backend <seu-registry>/educarecicla-backend:latest
docker push <seu-registry>/educarecicla-backend:latest

# Frontend
docker build -t educarecicla-frontend ./frontend-angular
docker tag educarecicla-frontend <seu-registry>/educarecicla-frontend:latest
docker push <seu-registry>/educarecicla-frontend:latest
```

#### Variáveis de ambiente no serviço de backend

Configure as seguintes variáveis no painel do serviço (ECS Task Definition, Cloud Run, etc.):

```
SPRING_DATASOURCE_URL=jdbc:postgresql://<host-do-banco>:5432/educarecicla
SPRING_DATASOURCE_DRIVER=org.postgresql.Driver
SPRING_DATASOURCE_USERNAME=<usuario>
SPRING_DATASOURCE_PASSWORD=<senha>
SPRING_JPA_DIALECT=org.hibernate.dialect.PostgreSQLDialect
SPRING_JPA_HIBERNATE_DDL_AUTO=update
GEMINI_API_KEY=<sua-chave>
YOLO_WEIGHTS_PATH=/app/models/yolov4.weights
YOLO_CONFIG_PATH=/app/models/yolov4.cfg
YOLO_NAMES_PATH=/app/models/coco.names
YOLO_CONFIDENCE=0.45
```

#### Banco de dados

Use um serviço gerenciado de PostgreSQL:
- AWS: RDS for PostgreSQL
- GCP: Cloud SQL (PostgreSQL)
- Azure: Azure Database for PostgreSQL

#### Modelos YOLOv4

Os arquivos de modelo (especialmente `yolov4.weights`, ~250 MB) devem ser disponibilizados via:
- Volume persistente montado no container (EFS na AWS, Filestore no GCP)
- Ou incluídos na imagem Docker (aumenta o tamanho da imagem significativamente)

### Opção 3 — Kubernetes (K8s)

Para ambientes Kubernetes, crie um `Deployment` e `Service` para cada componente, um `PersistentVolumeClaim` para os modelos YOLO e um `Secret` para as credenciais sensíveis.

Exemplo de Secret:
```yaml
apiVersion: v1
kind: Secret
metadata:
  name: educarecicla-secrets
type: Opaque
stringData:
  GEMINI_API_KEY: "sua_chave_aqui"
  SPRING_DATASOURCE_PASSWORD: "senha_do_banco"
```

### App Mobile em Produção

O app Flutter se conecta ao backend via URL configurada em `lib/services/api_service.dart`. Para produção:

1. Atualize a URL base para o endereço público do backend
2. Gere o APK (Android) ou IPA (iOS):

```bash
# Android
flutter build apk --release

# iOS (requer macOS e Xcode)
flutter build ios --release
```

### Considerações de Produção

- Use HTTPS em todos os serviços (Let's Encrypt + Nginx/Traefik como reverse proxy)
- Armazene `GEMINI_API_KEY` e credenciais do banco em um gerenciador de segredos (AWS Secrets Manager, GCP Secret Manager, HashiCorp Vault)
- Configure backups automáticos do PostgreSQL
- O YOLOv4 é computacionalmente intensivo — considere uma instância com GPU ou ajuste o `YOLO_CONFIDENCE` para reduzir o processamento
- O CORS está configurado como `*` — em produção, restrinja para os domínios da aplicação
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
