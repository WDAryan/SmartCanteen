# Backend Foundation

## Runtime

- Java 21
- Spring Boot 3.5.7
- Maven
- PostgreSQL
- Flyway migrations

## Configuration

The API reads database settings from environment variables:

- `DB_URL` (default: `jdbc:postgresql://localhost:5432/smartcanteen`)
- `DB_USERNAME` (default: `postgres`)
- `DB_PASSWORD` (default is a local placeholder; always override it)
- `SERVER_PORT` (default: `8080`)

Never commit real credentials. For local development, set environment variables in the terminal before starting the app.

## Database

Create a database named `smartcanteen` in PostgreSQL. On application startup, Flyway applies SQL files from `src/main/resources/db/migration`. Hibernate is configured with `ddl-auto: validate`; schema changes must be made through Flyway migrations.

The first migration creates the approved core entities plus supporting pickup-token and webhook-idempotency tables.

## Run

From the `backend` directory, with Maven available:

```powershell
$env:DB_URL = "jdbc:postgresql://localhost:5432/smartcanteen"
$env:DB_USERNAME = "postgres"
$env:DB_PASSWORD = "<your-local-postgres-password>"
mvn spring-boot:run
```

Verify:

- `GET http://localhost:8080/api/health`
- `GET http://localhost:8080/actuator/health`

The first endpoint is the application's simple API health check. The Actuator endpoint checks application health.

## Current scope

This milestone establishes the application, configuration, migration baseline, and health endpoint. Authentication, menu management, order lifecycle, payment gateway integration, demand reporting, and pickup verification will be implemented in later milestones.
