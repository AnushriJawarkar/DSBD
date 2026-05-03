-- ============================================================
-- Assignment B3 - Data Mining in Hive
-- Dataset: Forest Fire
-- ============================================================

-- Run in terminal first:
-- $ hiveserver2 &
-- $ hive

-- ============================================================
-- Step 1: Create Table
-- ============================================================

CREATE TABLE forest_fire(
  X INT,
  Y INT,
  month STRING,
  day STRING,
  FFMC FLOAT,
  DMC FLOAT,
  DC FLOAT,
  ISI FLOAT,
  temp FLOAT,
  RH INT,
  wind FLOAT,
  rain FLOAT,
  area FLOAT
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
TBLPROPERTIES ("skip.header.line.count"="1");

-- ============================================================
-- Step 2: Load Data
-- ============================================================

LOAD DATA LOCAL INPATH '/home/manas/DSBDA/Assignment_B3/forestfires.csv'
OVERWRITE INTO TABLE forest_fire;

-- ============================================================
-- Step 3: Verify Data
-- ============================================================

SELECT * FROM forest_fire LIMIT 5;

-- ============================================================
-- Step 4: Data Mining Queries
-- ============================================================

-- Total records
SELECT COUNT(*) as total_records FROM forest_fire;

-- Fire count by month
SELECT month, COUNT(*) as fire_count
FROM forest_fire
GROUP BY month
ORDER BY month;

-- Average area burned by month
SELECT month, ROUND(AVG(area), 2) as avg_area
FROM forest_fire
GROUP BY month
ORDER BY avg_area DESC;

-- High risk months (avg temp > 20)
SELECT month, ROUND(AVG(temp), 2) as avg_temp, COUNT(*) as fires
FROM forest_fire
GROUP BY month
HAVING AVG(temp) > 20
ORDER BY avg_temp DESC;

-- Top 5 largest fires
SELECT month, day, temp, wind, area
FROM forest_fire
ORDER BY area DESC
LIMIT 5;

-- Max temperature by month
SELECT month, MAX(temp) as max_temp
FROM forest_fire
GROUP BY month
ORDER BY max_temp DESC;
