-- Task 1: Previous day fare using LAG()

WITH daily AS
(
SELECT trip_date,
SUM(fare_inr) AS total_fare_inr
FROM trips
GROUP BY trip_date
)

SELECT trip_date,total_fare_inr,
LAG(total_fare_inr) OVER (ORDER BY trip_date) AS prev_day_fare,
total_fare_inr - LAG(total_fare_inr) OVER (ORDER BY trip_date) AS change_inr
FROM daily
ORDER BY trip_date
LIMIT 15;


-- Task 2: Next day fare using LEAD()

WITH daily AS
(
SELECT trip_date,
SUM(fare_inr) AS total_fare_inr
FROM trips
GROUP BY trip_date
),

next_day AS
(
SELECT
trip_date,total_fare_inr,
LEAD(total_fare_inr) OVER (ORDER BY trip_date) AS next_day_fare
FROM daily
)
SELECT trip_date,total_fare_inr,next_day_fare
FROM next_day
WHERE next_day_fare < total_fare_inr * 0.85
ORDER BY trip_date;
-- Number of days found: 19

-- Task 3: Running total of daily fare

WITH daily AS
(
SELECT trip_date,
SUM(fare_inr) AS total_fare_inr
FROM trips
GROUP BY trip_date
)
SELECT trip_date,total_fare_inr,
SUM(total_fare_inr) OVER (ORDER BY trip_date) AS cumulative_fare_inr
FROM daily
ORDER BY trip_date;

-- Last cumulative fare:- 193460
-- Total fare from trips table:- 193460


-- Task 4: Final report with all window functions

WITH daily AS
(
SELECT trip_date,
SUM(fare_inr) AS total_fare_inr
FROM trips
GROUP BY trip_date
)

SELECT trip_date,total_fare_inr,
LAG(total_fare_inr) OVER (ORDER BY trip_date) AS prev_day_fare,
LEAD(total_fare_inr) OVER (ORDER BY trip_date) AS next_day_fare,
SUM(total_fare_inr) OVER (ORDER BY trip_date) AS cumulative_fare_inr,
ROUND(AVG(total_fare_inr) OVER (ORDER BY trip_date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 2) AS ma7_fare_inr
FROM daily
ORDER BY trip_date;
