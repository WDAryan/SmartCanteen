# Local PostgreSQL setup

The backend expects a PostgreSQL database named `smartcanteen`.

## Create the database

In pgAdmin 4:

1. Connect to your local PostgreSQL 18 server.
2. Right-click **Databases** and choose **Create → Database**.
3. Enter `smartcanteen` as the database name.
4. Save.

Alternatively, in Query Tool connected to the default `postgres` database, run:

```sql
CREATE DATABASE smartcanteen;
```

Run this statement only once. PostgreSQL does not allow `CREATE DATABASE` inside a transaction block.

The Flyway migration in the backend creates the application tables automatically when the Spring Boot application starts.
