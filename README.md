<<<<<<< HEAD
# Little Lemon Database Engineering Capstone

## Project contents
- `sql/LittleLemonDB.sql`: MySQL 8 schema, sample records, required five procedures, transactional AddValidBooking, audit triggers.
- `sql/test_procedures.sql`: manual SQL checks with expected results.
- `python/booking_client.py`: command-line MySQL client and audit watcher.
- `tests/test_booking.py`: executable integration assertions (requires MySQL).
- `images/ER_diagram.png`: original six-table ER model; audit table is independent, preserving deleted booking IDs.
- `data/LittleLemon_data.xlsx`: supplied analysis dataset (separate from the demo booking records).
- `python/analyze_data.py`: reproducible Excel analytics; actual results in `tableau/analysis_results.md` and PNG charts in `images/`.
- `tableau/BUILD_TABLEAU.md`: steps for the remaining native Tableau workbook.

## Setup (MySQL 8)
Warning: the schema script deletes and recreates the demonstration database. Do not run against a production database.
Open the SQL file in MySQL Workbench and execute all statements, or run:
```sh
mysql -u root -p < sql/LittleLemonDB.sql
python -m pip install -r python/requirements.txt
python tests/test_booking.py
python python/booking_client.py max
python python/booking_client.py check 2022-10-10 5
python python/booking_client.py watch
```
In another terminal, run `python python/booking_client.py add 99 1 2099-12-10 4`, then `python python/booking_client.py update 99 2099-12-17`, then `python python/booking_client.py cancel 99`. The watcher prints committed audit events. Set DB_HOST, DB_PORT, DB_USER or DB_PASSWORD environment variables if necessary; otherwise enter password when prompted. The watcher is a polling demonstration for sequential transactions, not a production CDC system.

## Procedures
| Name | Parameters / purpose |
|---|---|
| GetMaxQuantity | none; maximum order quantity |
| ManageBooking | date, table; availability check (original signature retained) |
| AddBooking | booking ID, customer ID, date, table; insert with validation |
| UpdateBooking | booking ID, date; reschedule with conflict detection |
| CancelBooking | booking ID; delete |
| AddValidBooking | date, table, customer ID; transaction with rollback for duplicate table |

## Verification and limitations
Python syntax compilation, command-line help and dataset analytics were executed successfully. MySQL server, Workbench and Tableau Desktop were unavailable in the build environment. Integration assertions and SQL outputs are expected results, not recorded passes. No fabricated screenshots are included. The native .mwb and .twbx files must still be created in the respective applications. For Workbench: Database > Reverse Engineer > LittleLemonDB, arrange EER diagram, File > Save Model As `LittleLemonDB.mwb`, export diagram PNG. For Tableau follow the included guide. Capture real SQL results, Python watcher, and Tableau connection/dashboard screenshots before submission. The assignment does not specify ManageBooking parameters, so the original two-argument availability signature is retained and transactional insertion is provided separately; compare with the course exercise.
=======
# Little Lemon Booking System

## Contents
- `sql/LittleLemonDB.sql`: schema, sample data and stored procedures (MySQL 8)
- `python/booking_client.py`: Python client that calls the procedures
- `images/ER_diagram.png`: entity relationship diagram
- `data/LittleLemon_data.xlsx`: data source for the Tableau analysis

## Setup
    mysql -u root -p < sql/LittleLemonDB.sql
    pip install -r python/requirements.txt
    python python/booking_client.py

## Stored procedures
| Call | Purpose |
|---|---|
| `GetMaxQuantity()` | Largest quantity in any order |
| `ManageBooking(date, table)` | Shows whether a table is booked |
| `AddBooking(booking_id, customer_id, date, table)` | Adds a booking if ID and table are free |
| `UpdateBooking(booking_id, date)` | Moves a booking to another date |
| `CancelBooking(booking_id)` | Deletes a booking |
>>>>>>> a12a955fbb05ade8dda977c475a0ec7043b66501
