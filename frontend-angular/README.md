# FrontendAngular

This project was generated using [Angular CLI](https://github.com/angular/angular-cli) version 21.2.3.

## Development server

To start a local development server, run:

```bash
ng serve
```

Once the server is running, open your browser and navigate to `http://localhost:4200/`. The application will automatically reload whenever you modify any of the source files.

## Code scaffolding

Angular CLI includes powerful code scaffolding tools. To generate a new component, run:

```bash
ng generate component component-name
```

For a complete list of available schematics (such as `components`, `directives`, or `pipes`), run:

```bash
ng generate --help
```

## Building

To build the project run:

```bash
ng build
```

This will compile your project and store the build artifacts in the `dist/` directory. By default, the production build optimizes your application for performance and speed.

## Running unit tests

To execute unit tests with the [Vitest](https://vitest.dev/) test runner, use the following command:

```bash
ng test
```

## Running end-to-end tests

For end-to-end (e2e) testing, run:

```bash
ng e2e
```

Angular CLI does not come with an end-to-end testing framework by default. You can choose one that suits your needs.

## Additional Resources

For more information on using the Angular CLI, including detailed command references, visit the [Angular CLI Overview and Command Reference](https://angular.dev/tools/cli) page.





EducaRecicla Reconstruction Walkthrough
The project has been successfully rebuilt using Spring Boot for the backend and Angular for the frontend, following Clean Architecture principles.

Changes Made
Backend (Spring Boot)
Modular Monolith: Implemented three core modules: 
Auth
, 
Content
, and 
Gamification
.
Security: Configured JWT-based authentication with Spring Security.
Persistence: Used Spring Data JPA with an H2 in-memory database for demonstration (configured for PostgreSQL as well).
Domain Modeling: Created entities for 
User
, 
Category
, 
Content
, and 
UserProgress
.
Frontend (Angular)
Standalone Components: Utilized the latest Angular features for a modern, lightweight structure.

Core Services: Implemented 
AuthService
 with JWT handling and an HTTP interceptor to secure API calls.

Features:

LoginComponent
: Secure user authentication flow.
ContentListComponent
: Display and filtering of educational materials by category.
Gamification
: Integrated points and level tracking in the main layout.
Styling: Applied a premium CSS theme with a responsive navbar and card-based layout.

AI Recognition: New 
AIController
 and 
RecognitionComponent
 for material identification (mocked logic).

Community Feed: 
CommunityController
 and 
FeedComponent
 for social interaction and post sharing.

Leaderboard: 
LeaderboardController
 and 
LeaderboardComponent
 for displaying user rankings based on points.

Environmental Impact: 
LocationController
 and 
ImpactReportComponent
 for localized sustainability data.

Verification Results
Backend Build
Successfully compiled using Maven (29 source files):

bash
mvn clean compile
 All modules (Auth, Content, Gamification, AI, Community, Location) compiled without errors.
Frontend Build
Successfully generated application bundle with new components:

bash
npm run build
 Application bundle generation complete.
 Navigation bar updated and verified.
Dockerization
 Backend Dockerfile: Multistage build using eclipse-temurin:17-jre.
 Frontend Dockerfile: Multistage build served via Nginx.
 Docker Compose: Orchestrates frontend, backend, and postgres:15.
 PostgreSQL Integration: Backend automatically connects to Postgres when running in Docker.
How to Run
Backend:
bash
cd backend-springboot
mvn spring-boot:run
Frontend:
bash
cd frontend-angular
npm start
Access the application at http://localhost:4200.
Local (Dev Mode)
Backend:
bash
cd backend-springboot
mvn spring-boot:run
Frontend:
bash
cd frontend-angular
npm start
Docker (Production-ready)
Start all services:
bash
docker compose up -d
Frontend: http://localhost (porta 80)
Backend: http://localhost:8080
Postgres: Porta 5432