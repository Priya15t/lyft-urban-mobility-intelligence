USE lyft_urban_mobility;
# january month
LOAD DATA LOCAL INFILE
'D:/Lyft_BikeShare_Analytics/202601-baywheels-tripdata.csv'
INTO TABLE january_trips
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    ride_id,
    rideable_type,
    started_at,
    ended_at,
    start_station_name,
    start_station_id,
    end_station_name,
    end_station_id,
    start_lat,
    start_lng,
    end_lat,
    end_lng,
    member_casual
);

SELECT COUNT(*) AS total_rows
FROM january_trips;

#february month
CREATE TABLE february_trips LIKE january_trips;

LOAD DATA LOCAL INFILE
'D:/Lyft_BikeShare_Analytics/202602-baywheels-tripdata.csv'
INTO TABLE february_trips
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(ride_id, rideable_type, started_at, ended_at,
 start_station_name, start_station_id,
 end_station_name, end_station_id,
 start_lat, start_lng, end_lat, end_lng,
 member_casual);
 
SELECT 'February', COUNT(*) FROM february_trips

# march month
USE lyft_urban_mobility;

CREATE TABLE march_trips LIKE january_trips;

LOAD DATA LOCAL INFILE
'D:/Lyft_BikeShare_Analytics/202603-baywheels-tripdata.csv'
INTO TABLE march_trips
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    ride_id,
    rideable_type,
    started_at,
    ended_at,
    start_station_name,
    start_station_id,
    end_station_name,
    end_station_id,
    start_lat,
    start_lng,
    end_lat,
    end_lng,
    member_casual
);

SELECT COUNT(*) AS total_rows
FROM march_trips;

# april month

CREATE TABLE april_trips LIKE january_trips;

LOAD DATA LOCAL INFILE
'D:/Lyft_BikeShare_Analytics/202604-baywheels-tripdata.csv'
INTO TABLE april_trips
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(ride_id, rideable_type, started_at, ended_at,
 start_station_name, start_station_id,
 end_station_name, end_station_id,
 start_lat, start_lng, end_lat, end_lng,
 member_casual);
 
 SELECT 'April', COUNT(*) FROM april_trips
 
 # may
 CREATE TABLE may_trips LIKE january_trips;

LOAD DATA LOCAL INFILE
'D:/Lyft_BikeShare_Analytics/202605-baywheels-tripdata.csv'
INTO TABLE may_trips
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(ride_id, rideable_type, started_at, ended_at,
 start_station_name, start_station_id,
 end_station_name, end_station_id,
 start_lat, start_lng, end_lat, end_lng,
 member_casual);
 
 SELECT 'May', COUNT(*) FROM may_trips
 
 #june
CREATE TABLE june_trips LIKE january_trips;

LOAD DATA LOCAL INFILE
'D:/Lyft_BikeShare_Analytics/202606-baywheels-tripdata.csv'
INTO TABLE june_trips
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(ride_id, rideable_type, started_at, ended_at,
 start_station_name, start_station_id,
 end_station_name, end_station_id,
 start_lat, start_lng, end_lat, end_lng,
 member_casual);
 
 SELECT 'June', COUNT(*) FROM june_trips
 
 #july
CREATE TABLE july_trips LIKE january_trips;

LOAD DATA LOCAL INFILE
'D:/Lyft_BikeShare_Analytics/202607-baywheels-tripdata.csv'
INTO TABLE july_trips
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(ride_id, rideable_type, started_at, ended_at,
 start_station_name, start_station_id,
 end_station_name, end_station_id,
 start_lat, start_lng, end_lat, end_lng,
 member_casual);
 
 SELECT 'July', COUNT(*) FROM july_trips
 
 #Aug
CREATE TABLE august_trips LIKE january_trips;

LOAD DATA LOCAL INFILE
'D:/Lyft_BikeShare_Analytics/202608-baywheels-tripdata.csv'
INTO TABLE august_trips
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(ride_id, rideable_type, started_at, ended_at,
 start_station_name, start_station_id,
 end_station_name, end_station_id,
 start_lat, start_lng, end_lat, end_lng,
 member_casual);
 
 SELECT 'August', COUNT(*) FROM august_trips
 
 #sep
 CREATE TABLE september_trips LIKE january_trips;

LOAD DATA LOCAL INFILE
'D:/Lyft_BikeShare_Analytics/202609-lyftbikes-tripdata.csv'
INTO TABLE september_trips
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(ride_id, rideable_type, started_at, ended_at,
 start_station_name, start_station_id,
 end_station_name, end_station_id,
 start_lat, start_lng, end_lat, end_lng,
 member_casual);
 
 SELECT 'September', COUNT(*) FROM september_trips
 
 #oct
CREATE TABLE october_trips LIKE january_trips;

LOAD DATA LOCAL INFILE
'D:/Lyft_BikeShare_Analytics/202610-baywheels-tripdata.csv'
INTO TABLE october_trips
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(ride_id, rideable_type, started_at, ended_at,
 start_station_name, start_station_id,
 end_station_name, end_station_id,
 start_lat, start_lng, end_lat, end_lng,
 member_casual);
 
 SELECT 'October', COUNT(*) FROM october_trips
 
 #nov
CREATE TABLE november_trips LIKE january_trips;

LOAD DATA LOCAL INFILE
'D:/Lyft_BikeShare_Analytics/202611-baywheels-tripdata.csv'
INTO TABLE november_trips
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(ride_id, rideable_type, started_at, ended_at,
 start_station_name, start_station_id,
 end_station_name, end_station_id,
 start_lat, start_lng, end_lat, end_lng,
 member_casual);
 
 SELECT 'November', COUNT(*) FROM november_trips;
 
SELECT 'January' AS month, COUNT(*) AS total_rows FROM january_trips
UNION ALL
SELECT 'February', COUNT(*) FROM february_trips
UNION ALL
SELECT 'March', COUNT(*) FROM march_trips
UNION ALL
SELECT 'April', COUNT(*) FROM april_trips
UNION ALL
SELECT 'May', COUNT(*) FROM may_trips
UNION ALL
SELECT 'June', COUNT(*) FROM june_trips
UNION ALL
SELECT 'July', COUNT(*) FROM july_trips
UNION ALL
SELECT 'August', COUNT(*) FROM august_trips
UNION ALL
SELECT 'September', COUNT(*) FROM september_trips
UNION ALL
SELECT 'October', COUNT(*) FROM october_trips
UNION ALL
SELECT 'November', COUNT(*) FROM november_trips;

