-- Task 1: Top 20 expensive trips
SELECT trip_id,distance_km,fare_inr,
ROUND(AVG(fare_inr) OVER (), 2) AS avg_fare_all,
ROUND(fare_inr - AVG(fare_inr) OVER (), 2)
AS diff_from_avg
FROM trips
ORDER BY fare_inr DESC, trip_id ASC
LIMIT 20;


-- Task 2: Ranking of longest trips

SELECT trip_id,distance_km,
ROW_NUMBER() OVER (ORDER BY distance_km DESC, trip_id ASC) AS row_num,
RANK() OVER (ORDER BY distance_km DESC) AS rnk,
DENSE_RANK() OVER (ORDER BY distance_km DESC) AS dense_rnk
FROM trips
ORDER BY distance_km DESC, trip_id ASC
LIMIT 15;


-- Task 3: Top 3 earning drivers in each city

WITH driver_totals AS( SELECT d.driver_id,d.driver_name,d.city,
SUM(t.fare_inr) AS total_fare
FROM drivers d
INNER JOIN trips t
ON d.driver_id = t.driver_id
GROUP BY d.driver_id, d.driver_name,d.city),
ranked_drivers AS(SELECT driver_id,driver_name,city,total_fare,
ROW_NUMBER()
OVER (PARTITION BY city ORDER BY total_fare DESC) AS row_num FROM driver_totals)
SELECT driver_id,driver_name,city,total_fare,row_num
FROM ranked_drivers
WHERE row_num <= 3
ORDER BY city, row_num;