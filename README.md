
# SQL Fundamentals: Commands, Relationships, and Constraints

This project is a practical, beginner-friendly primer covering SQL basics, PostgreSQL shortcuts, database relationships, and runnable examples (schema, sample data, and queries).

## Contents
- `docs/SQL_Fundamentals_Project.docx` — Illustrated guide with concepts and examples
- `sql/schema.sql` — Database schema with tables, keys, and constraints
- `sql/sample_data.sql` — Starter dataset to populate the schema
- `sql/queries.sql` — Common queries (SELECT, INSERT, JOINs, constraints usage)
- `psql_cheatsheet.md` — Handy PostgreSQL terminal reference
- `images/relationships.png` — Diagram of common relationships

## Quick Start (PostgreSQL)
1. **Create a database**
   ```bash
   createdb sample_shop
   ```
2. **Load schema & data**
   ```bash
   psql -d sample_shop -f sql/schema.sql
   psql -d sample_shop -f sql/sample_data.sql
   ```
3. **Run example queries**
   ```bash
   psql -d sample_shop -f sql/queries.sql
   ```

### Windows (PowerShell) tips
- Install PostgreSQL (from https://www.postgresql.org/download/), ensure `psql` is in PATH.
- Open **psql**:
  ```bash
  psql -U postgres -d sample_shop
  ```
- If authentication is required, enter your PostgreSQL password.

## Submission Guide
- **GitHub** (recommended):
  1. Unzip or push the folder contents to a new repository.
  2. Include this README and the `/sql` files.
  3. Add screenshots of running queries if required.
  4. Share the repository link as your submission.

- **Zip Submission**:
  - Submit the generated file: `SQL_Fundamentals_Project.zip`.

- **LMS/Email**:
  - Attach the ZIP and provide brief notes about what you executed.

---
**Generated:** 2025-12-17 08:04:14
