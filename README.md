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
