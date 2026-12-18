# Hotel Booking System (MySQL)

Name: Mandar Dhake
Student ID: GH1058568
Video demonstration:https://youtu.be/-9qEkF1-p4U

GitHub repository: https://github.com/mandardhakede-ui/hotel-reservation-database

## Quick start

```
git clone https://github.com/mandardhakede-ui/hotel-reservation-database.git
cd hotel-reservation-database
mysql -u root -p < sql/01_create_and_load.sql
```

If the `mysql` command does not work on your computer, open `sql/01_create_and_load.sql` in MySQL Workbench and run it there.

## About this project

It is a small database for a hotel. It stores rooms, guests, bookings, extra services (such as breakfast or parking) and payments. You can find free rooms for a date range, see how much money came in each month, check what a guest has paid, and add, change or delete bookings. Everything is written in plain SQL for MySQL.

## Purpose

I chose a hotel because the connections between the data are easy to picture: one guest can book many times, one room is booked many times, and one stay can include several services and several payments. A spreadsheet would repeat the same guest and room details again and again. With a database each fact is stored once, and the rules (for example, check-out must be after check-in) are checked by MySQL itself. The full explanation, the ER diagram and the results are in the report, `SQL_Project.docx`.

## Installation

- MySQL Server 8.0.16 or newer (older versions ignore CHECK rules)
- MySQL Workbench, or any other MySQL client
- No other packages to install
- Keep the three files in the `sql` folder together

## Example usage

Run the setup script first. It creates the database `hotel_easy` with sample data (7 rooms, 6 guests, 3 staff, 7 reservations and 6 payments). Then run a query, for example the payments per month:

```
USE hotel_easy;

SELECT DATE_FORMAT(paid_at, '%Y-%m') AS month,
       COUNT(*) AS payments,
       SUM(amount) AS total
FROM payments
GROUP BY month
ORDER BY month;
```

Result:

```
month     payments   total
2026-10   2          528.00
2026-11   3          1614.00
2026-12   1          500.00
```

Wrong data is rejected. For example, this booking ends before it starts:

```
INSERT INTO reservations (guest_id, room_id, check_in, check_out, num_guests, nightly_rate)
VALUES (2, 1, '2027-01-07', '2027-01-05', 1, 70);
```

MySQL answers with `Check constraint 'reservations_chk_1' is violated.`

## Key features

- Eight linked tables with primary keys and foreign keys
- Rules in the table definitions: NOT NULL, UNIQUE and CHECK
- Free-room search for any date range
- Payments per month, and room cost against amount paid for each booking
- Repeat guests (HAVING) and guests who never booked (subquery)
- Insert, update and delete examples
- Four tests that must fail, to show that wrong data is rejected

Limitation: the database does not stop two bookings for the same room from overlapping. The free-room query is used to check this before a booking is made.

## Files

| File | What it does |
| --- | --- |
| sql/01_create_and_load.sql | Creates the database and all tables, and loads the sample data |
| sql/02_queries.sql | Nine example queries: join, aggregation, HAVING, subquery, insert, update, delete |
| sql/03_rule_tests.sql | Four statements that are supposed to fail |
| docs/query_results.txt | The output from running the scripts |
| ER_diagram.png | The ER diagram |
| SQL_Project.docx | The project report |
