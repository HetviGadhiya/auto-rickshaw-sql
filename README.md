# Auto-Rickshaw Trips SQL Project

## Project Overview
This project uses fictional auto-rickshaw trip data to practice SQL Window Functions and CTEs using MySQL.

The dataset contains driver details and trip records from four cities: Ahmedabad, Surat, Vadodara, and Rajkot.

## Database Details

- Database Name: `auto_db`
- Total Drivers: 30
- Total Trips: 900
- Cities: Ahmedabad, Surat, Vadodara, Rajkot
- Trip Distance: 1 to 25 KM
- Trip Dates: January 2026 onwards

## Project Files

- `make_auto_seed.py` – Generates fictional driver and trip data.
- `auto_seed.sql` – Creates tables and inserts data into MySQL.
- `auto_windows_part1.sql` – Contains SQL queries using Window Functions and CTEs.

## SQL Tasks Completed

### Task 1: Database Creation
- Generated 30 drivers and 900 trips using Python.
- Created the `drivers` and `trips` tables.
- Loaded data into the `auto_db` database.

### Task 2: Average Fare Analysis
- Used `AVG() OVER()` to calculate the average fare of all trips.
- Found the 20 most expensive trips.
- Calculated the difference between individual fare and average fare.

### Task 3: Ranking Longest Trips
Used three Window Functions:
- `ROW_NUMBER()`
- `RANK()`
- `DENSE_RANK()`

Displayed the 15 longest trips and compared their ranking results.

### Task 4: Top 3 Earning Drivers in Each City
- Used CTEs to calculate total fare per driver.
- Used `PARTITION BY` to rank drivers city-wise.
- Used `ROW_NUMBER()` to find the top 3 earning drivers in each city.
- Generated 12 final rows.

## SQL Concepts Used

- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- INNER JOIN
- GROUP BY
- SUM()
- AVG()
- ROUND()
- ORDER BY
- LIMIT
- Window Functions
- CTE (Common Table Expression)

### Advanced SQL Window Functions – Part 2

**File:** `auto_windows_part2.sql`

This file contains advanced SQL window function queries using daily trip fare data.

**Topics Covered:**

- **LAG():** Finds the previous day's total fare.
- **LEAD():** Finds the next day's total fare and filters days where the next day's fare is below 85% of the current day's fare.
- **Running Total:** Calculates cumulative fare for all 90 days.
- **7-Day Moving Average:** Calculates the average fare over the current day and previous 6 days.

**Key Results:**
- Daily records: 90
- Previous day fare analysis: First 15 days
- Days matching the 85% condition: 19
- Running total and 7-day moving average report: 90 rows

**SQL Concepts Used:** CTE, LAG(), LEAD(), SUM() OVER(), AVG() OVER(), ORDER BY, ROWS BETWEEN.

## Tools Used

- Python
- MySQL
- phpMyAdmin
- VS Code
