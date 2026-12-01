# Library Database

Team project for the course Advanced Database Theory.

Team: Abilzhanova Akbota, Taskyn Kaltayev (IT3-2303)

PostgreSQL 17 database for a public library with several branches: catalog of books, authors, publishers and genres, physical copies in branches, members, staff, loans, reservations and fines. The database has 12 tables in 3NF.

![ER diagram](docs/er_diagram.png)

## Parts

| Part | Topic | Script |
|------|-------|--------|
| 0 | Database Implementation | [part00_database_implementation.sql](sql/part00_database_implementation.sql) |
| 1 | PostgreSQL with CSV format | [part01_csv_export.sql](sql/part01_csv_export.sql) |
| 2 | PostgreSQL with JSON format | [part02_json_export.sql](sql/part02_json_export.sql) |
| 3 | Window functions | [part03_window_functions.sql](sql/part03_window_functions.sql) |
| 4 | Window functions (continuation) | [part04_window_functions_2.sql](sql/part04_window_functions_2.sql) |
| 5 | Roles | [part05_roles.sql](sql/part05_roles.sql) |
| 6 | Privileges | [part06_privileges.sql](sql/part06_privileges.sql) |
| 7 | Transactions | [part07_transactions.sql](sql/part07_transactions.sql) |
| 8 | Indexes | [part08_indexes.sql](sql/part08_indexes.sql) |
| 9 | System Catalogs and Information Functions | [part09_system_catalogs.sql](sql/part09_system_catalogs.sql) |
| 10 | Database Activity Monitoring | [part10_activity_monitoring.sql](sql/part10_activity_monitoring.sql) |
| 11 | Backup and Recovery | [part11_backup_recovery.sql](sql/part11_backup_recovery.sql) |

Part 11 also has [part11_backup_recovery.cmd](sql/part11_backup_recovery.cmd) with the pg_dump and pg_restore commands.

## How to run

1. Create the database: `createdb -U postgres library`
2. Run `sql/part00_database_implementation.sql` to create the tables and sample data.
3. Run the scripts of the other parts in order in pgAdmin or psql.

## Documents

- [Project report](docs/Project_Report.pdf)
- [Presentation](docs/Presentation.pptx)
