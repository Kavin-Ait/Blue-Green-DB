# Blue-Green Deployment: PostgreSQL Database

The database tier of the Task Manager blue-green project. PostgreSQL 16 runs in Docker, and the schema is created from SQL migration files. The database is kept separate from the application so that releasing a new application version does not replace the data.

## Architecture

```
Blue app  ─┐
           ├──> PostgreSQL 16 (port 5432) ──> Docker volume: postgres_data
Green app ─┘
```

## Project Structure

```
.
├── docker-compose.yml
└── migrations/
    ├── 001_create_users.sql
    └── 002_create_tasks.sql
```

## Schema

**users:** `id` (serial, primary key), `name`, `email` (unique), `password` (bcrypt hash), `created_at`

**tasks:** `id` (serial, primary key), `user_id` (foreign key to users, cascade delete), `title`, `description`, `created_at`

## Run

Set your own `POSTGRES_PASSWORD` (preferably through an `.env` file), then:

```bash
docker compose up -d
docker exec -it taskmanager-postgres psql -U taskmanager_user -d taskmanager -c '\dt'
```

## How Migrations Run

The `migrations` folder is mounted into `/docker-entrypoint-initdb.d`. PostgreSQL runs these files in name order **only when the data volume is empty** (first start). For a later schema change, add a new file and apply it manually:

```bash
docker exec -i taskmanager-postgres psql -U taskmanager_user -d taskmanager < migrations/003_change.sql
```

## Blue-Green Schema Rule

Both application versions may use the same database, so schema changes must stay backward compatible: add columns or tables first, and remove old ones only after no version uses them.

## Backup and Restore

```bash
docker exec taskmanager-postgres pg_dump -U taskmanager_user taskmanager > backup.sql
docker exec -i taskmanager-postgres psql -U taskmanager_user -d taskmanager < backup.sql
```

## Security

Allow port 5432 only from the backend security group.
