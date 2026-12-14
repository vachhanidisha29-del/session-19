USE hrdb;

CREATE TABLE IF NOT EXISTS meter_readings_big (
    reading_id INT PRIMARY KEY,
    flat_no VARCHAR(10),
    reading_date DATE,
    units_kwh INT
);

SET SESSION cte_max_recursion_depth = 100000;

INSERT INTO meter_readings_big
    (reading_id, flat_no, reading_date, units_kwh)
WITH RECURSIVE numbers AS (
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1
    FROM numbers
    WHERE n < 100000
)
SELECT
    n,
    CONCAT(
        CHAR(65 + (MOD(n, 200) DIV 50)),
        '-',
        101 + MOD(n, 50)
    ) AS flat_no,
    DATE_ADD(
        '2024-01-01',
        INTERVAL MOD(n * 7, 731) DAY
    ) AS reading_date,
    90 + MOD(n * 13, 361) AS units_kwh
FROM numbers;

SELECT COUNT(*) AS total_records
FROM meter_readings_big;




-- Q2

SELECT *
FROM meter_readings_big
WHERE flat_no = 'B-107';

EXPLAIN
SELECT *
FROM meter_readings_big
WHERE flat_no = 'B-107';


-- Q3 
CREATE INDEX idx_flat_no
ON meter_readings_big (flat_no);

SELECT *
FROM meter_readings_big
WHERE flat_no = 'B-107';   

EXPLAIN
SELECT *
FROM meter_readings_big
WHERE flat_no = 'B-107';


-- Q4 

SELECT *
FROM meter_readings_big
WHERE YEAR(reading_date) = 2025
AND MONTH(reading_date) = 10;

EXPLAIN
SELECT *
FROM meter_readings_big
WHERE YEAR(reading_date) = 2025
AND MONTH(reading_date) = 10;



