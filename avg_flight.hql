-- ============================================================
-- Assignment A3 - HiveQL Flight Information System
-- Part e: Average Departure Delay per Day in 2008
-- ============================================================

-- $ hive

-- Create flight_data table with full schema
CREATE TABLE flight_data(
   year INT,
   month INT,
   day INT,
   day_of_week INT,
   dep_time INT,
   crs_dep_time INT,
   arr_time INT,
   crs_arr_time INT,
   unique_carrier STRING,
   flight_num INT,
   tail_num STRING,
   actual_elapsed_time INT,
   crs_elapsed_time INT,
   air_time INT,
   arr_delay INT,
   dep_delay INT,
   origin STRING,
   dest STRING,
   distance INT,
   taxi_in INT,
   taxi_out INT,
   cancelled INT,
   cancellation_code STRING,
   diverted INT,
   carrier_delay STRING,
   weather_delay STRING,
   nas_delay STRING,
   security_delay STRING,
   late_aircraft_delay STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ',';

-- Load 2008.csv
-- On Cloudera VM:
LOAD DATA LOCAL INPATH '/home/cloudera/2008.csv' OVERWRITE INTO TABLE flight_data;

-- On Ubuntu:
-- LOAD DATA LOCAL INPATH '/home/manas/2008.csv' OVERWRITE INTO TABLE flight_data;

-- View sample data
SELECT * FROM flight_data LIMIT 10;

-- Show tables
SHOW TABLES;

-- Average departure delay per day in 2008
SELECT day, AVG(dep_delay) as avg_dep_delay
FROM flight_data
WHERE year = 2008
GROUP BY day
ORDER BY day;

-- Bonus: Average arrival delay from SFO in January
SELECT avg(arr_delay)
FROM flight_data
WHERE month = 1
AND origin = 'SFO';
