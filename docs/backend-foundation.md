# Backend Foundation

## Runtime

- Java 21
- Spring Boot 3.5.7
- Project-local Maven bootstrap (Apache Maven 3.9.11)
- PostgreSQL
- Flyway migrations

## Configuration

The API reads database settings from environment variables:

- `DB_URL` (default: `jdbc:postgresql://localhost:5432/smartcanteen`)
- `DB_USERNAME` (default: `postgres`)
- `DB_PASSWORD` (default: a local placeholder; always override it)
- `SERVER_PORT` (default: `8080`)

Never commit real credentials. Set environment variables in PowerShell before starting the app.

## Create the database

In pgAdmin 4, create a database named `smartcanteen`, or connect to the default `postgres` database and run:

```sql
CREATE DATABASE smartcanteen;
```

Run this statement only once and outside a transaction block.

## Run on Windows

From the repository root:

```powershell
cd backend
.\mvnw.cmd -version
```

The first invocation downloads Apache Maven 3.9.11 into your user profile Maven wrapper cache. Later invocations reuse that local copy.

Set your local database credentials in the same PowerShell session:

```powershell
$env:DB_URL = "jdbc:postgresql://localhost:5432/smartcanteen"
$env:DB_USERNAME = "postgres"
$env:DB_PASSWORD = "<your-local-postgres-password>"
.\mvnw.cmd clean verify
.\mvnw.cmd spring-boot:run
```

Do not put your real password in a committed file or paste it into chat.

## Verify

- `GET http://localhost:8080/api/health`
- `GET http://localhost:8080/actuator/health`

Flyway applies SQL files from `src/main/resources/db/migration` at startup. Hibernate uses `ddl-auto: validate`; schema changes must be made through new Flyway migrations.

## Automated build

GitHub Actions runs `mvn verify` with Java 21 for pushes to the feature branch and pull requests targeting `main`.

## Current scope

This milestone establishes the application, configuration, migration baseline, and health endpoint. Authentication, menu management, order lifecycle, payment gateway integration, demand reporting, and pickup verification will be implemented in later milestones.
