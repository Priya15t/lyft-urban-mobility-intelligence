# Lyft – Urban Mobility Intelligence
### End-to-End Data Analytics Project | MySQL • Power Query • Power BI

![Project](https://img.shields.io/badge/Project-Data%20Analytics-2563EB)
![Database](https://img.shields.io/badge/Database-MySQL-4479A1)
![Visualization](https://img.shields.io/badge/Visualization-Power%20BI-F2C811)
![Status](https://img.shields.io/badge/Status-Completed%20Dashboard%20Development-16A34A)

## 1. Project Overview

**Lyft – Urban Mobility Intelligence** is an end-to-end data analytics project that explores bike-sharing trip data from **Bay Wheels**, the bike-share service operating in the San Francisco Bay Area.

The project uses **MySQL** to store and query monthly trip datasets and **Microsoft Power BI** to prepare, analyze, and visualize the data. The report contains five dashboard pages covering overall performance, rider behaviour, station activity, ride demand over time, and bike and route performance.

The goal is to turn trip-level data into clear, useful insights that can support operational analysis and business decision-making.

## 2. Author & Training Details

| Field | Details |
|---|---|
| **Student Code** | `[Enter your Student Code]` |
| **Student Name** | Priyadharshini T |
| **Training Organization** | Anudip Foundation *(please confirm the exact organization name used in your course)* |
| **Course** | Data Analyst |
| **Project Name** | Lyft – Urban Mobility Intelligence |

> **Before publishing:** Replace the Student Code placeholder with your assigned code. Confirm the official spelling of the training organization and course title used by your institute.

## 3. Project Objectives

- Combine monthly bike-sharing trip data for analysis.
- Store and validate the source data using MySQL.
- Clean and transform the data using Power Query.
- Analyze member and casual rider behaviour.
- Explore ride demand by date, day, and hour.
- Compare activity across start and end stations.
- Examine bike-type usage and frequently used routes.
- Build an interactive five-page Power BI report.

## 4. Dataset Description

| Item | Description |
|---|---|
| Dataset | Bay Wheels trip data |
| Service | Bay Wheels |
| Company | Lyft |
| Geographic coverage | San Francisco Bay Area |
| Period used | January–November 2026 |
| Source files | 11 monthly CSV files |
| Approximate source volume | About 5.8 million trip records |
| Original format | CSV |

**Official data source:** [Bay Wheels Trip Data Archive](https://s3.amazonaws.com/baywheels-data/index.html)

### Main source columns

| Column | Description |
|---|---|
| `ride_id` | Unique ride identifier |
| `rideable_type` | Type of bike used |
| `started_at` | Ride start timestamp |
| `ended_at` | Ride end timestamp |
| `start_station_name` | Starting station name |
| `start_station_id` | Starting station identifier |
| `end_station_name` | Ending station name |
| `end_station_id` | Ending station identifier |
| `start_lat`, `start_lng` | Starting coordinates |
| `end_lat`, `end_lng` | Ending coordinates |
| `member_casual` | Rider category |

The source archive may contain monthly file or schema variations. The imported files were reviewed and combined for this project.

## 5. Tools & Technologies

| Tool / Technology | Usage |
|---|---|
| MySQL | Database creation, data storage, SQL queries, and validation |
| MySQL Workbench | Database administration and CSV imports |
| Microsoft Power BI Desktop | Data model and dashboard development |
| Power Query | Data cleaning, appending, and transformation |
| DAX | KPI and analytical measure calculations |
| Microsoft Excel | Data inspection and validation |
| GitHub | Project version control and sharing |

## 6. Project Workflow

1. **Data collection** – Downloaded 11 monthly CSV files from the official Bay Wheels data archive.
2. **Database setup** – Created the `lyft_urban_mobility` database in MySQL.
3. **Data import** – Created monthly tables and loaded the corresponding CSV files.
4. **Data validation** – Checked table structures, row counts, and sample records.
5. **Power BI connection** – Connected Power BI Desktop to the MySQL database.
6. **Data integration** – Appended the monthly data into the `All_Trips` Power Query.
7. **Data cleaning** – Reviewed missing station details, duplicate ride IDs, and ride-duration values.
8. **Data transformation** – Created date, time, weekday, month, day-type, route, and ride-duration fields.
9. **DAX development** – Created measures for ride counts, rider shares, duration checks, and station counts.
10. **Dashboard development** – Designed five report pages for different analytical areas.

## 7. MySQL Database Development

The project database is named:

```sql
CREATE DATABASE lyft_urban_mobility;
USE lyft_urban_mobility;
```

Monthly tables were created for the 11 source files. CSV data was imported using `LOAD DATA LOCAL INFILE`.

Example import statement:

```sql
LOAD DATA LOCAL INFILE
'D:/Lyft_BikeShare_Analytics/202601-baywheels-tripdata.csv'
INTO TABLE january_trips
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
```

Basic validation queries included:

```sql
SHOW TABLES;

DESCRIBE january_trips;

SELECT COUNT(*)
FROM january_trips;

SELECT *
FROM january_trips
LIMIT 10;
```

The import statement is an example for the January file. File paths and table names should be adjusted for each monthly import.

## 8. Data Cleaning & Transformation

Data preparation was performed in **Power Query** in Power BI.

### Cleaning activities

- Appended the 11 monthly source queries into the `All_Trips` query.
- Reviewed missing values in station name and station ID columns.
- Replaced missing station details with `Unknown` where appropriate.
- Checked `ride_id` for duplicate values and reviewed duplicate records.
- Created a ride-duration field from the start and end timestamps.
- Identified zero and negative ride-duration records for validation.
- Applied suitable data types to text, date/time, whole-number, and decimal-number columns.
- Used station reference helper queries during station-related preparation. These helper queries were not intended as the main reporting table.

### Ride duration calculation

The ride duration in minutes was calculated from the difference between the ride end and start timestamps.

Example Power Query custom column:

```powerquery
Duration.TotalMinutes([ended_at] - [started_at])
```

The resulting `ride_duration_minutes` field was used for duration analysis and validation. Zero and negative values were kept identifiable for data-quality review rather than being treated as valid positive ride durations.

### Additional calculated columns

| Column | Purpose |
|---|---|
| `Start Date` | Date on which the ride started |
| `Start Hour` | Hour of ride start |
| `Day Name` | Name of the weekday |
| `Day Number` | Numeric weekday sort order |
| `Month Name` | Month name |
| `Month Number` | Numeric month sort order |
| `Month Year` | Month and year for trend analysis |
| `Day Type` | Weekday/weekend grouping |
| `Route` | Combined start and end station information |

## 9. DAX Measures

The following 13 measures were created and organized in a separate **All Measures** table.

| No. | Measure | Purpose |
|---:|---|---|
| 1 | `Total Rides` | Counts rows in the reporting table |
| 2 | `Unique Rides` | Counts distinct ride IDs |
| 3 | `Member Rides` | Counts member rides |
| 4 | `Casual Rides` | Counts casual rides |
| 5 | `Member Ride %` | Calculates the member share of rides |
| 6 | `Casual Ride %` | Calculates the casual share of rides |
| 7 | `Average Ride Duration` | Calculates average positive ride duration |
| 8 | `Valid Duration Rides` | Counts rides with positive duration |
| 9 | `Zero Duration Rides` | Counts rides with zero duration |
| 10 | `Negative Duration Rides` | Counts rides with negative duration |
| 11 | `Total Start Stations` | Counts distinct known start stations |
| 12 | `Total End Stations` | Counts distinct known end stations |
| 13 | `Blank Ride IDs` | Counts rows with blank ride IDs |

### Selected DAX formulas

**Total Rides**

```dax
Total Rides =
COUNTROWS('All_Trips')
```

**Unique Rides**

```dax
Unique Rides =
DISTINCTCOUNT('All_Trips'[ride_id])
```

**Member Rides**

```dax
Member Rides =
CALCULATE(
    [Total Rides],
    'All_Trips'[member_casual] = "member"
)
```

**Casual Rides**

```dax
Casual Rides =
CALCULATE(
    [Total Rides],
    'All_Trips'[member_casual] = "casual"
)
```

**Member Ride Percentage**

```dax
Member Ride % =
DIVIDE([Member Rides], [Total Rides], 0)
```

**Casual Ride Percentage**

```dax
Casual Ride % =
DIVIDE([Casual Rides], [Total Rides], 0)
```

**Average Ride Duration**

```dax
Average Ride Duration =
CALCULATE(
    AVERAGE('All_Trips'[ride_duration_minutes]),
    'All_Trips'[ride_duration_minutes] > 0
)
```

## 10. Power BI Dashboard

The Power BI report contains **five dashboard pages**. Add your final screenshots to the `Dashboard_Screenshots` folder and use the filenames shown below.

### Page 1 – Executive Overview

Provides a high-level view of bike-sharing activity.

**Analysis included:**
- Total rides
- Member and casual rides
- Member and casual ride percentages
- Average ride duration
- Monthly ride trend
- Rider distribution
- Weekday distribution
- Bike-type distribution

![Station Performance](<C:/Users/ELCOT/Pictures/Screenshots/Station performance Analysis.png>)

### Page 2 – Rider Behaviour Analysis

Explores differences in usage between member and casual riders.

**Analysis included:**
- Rides by rider category
- Weekday and weekend usage
- Hourly ride patterns by rider type
- Average ride duration by rider type
- Monthly rider behaviour

![Rider Behaviour Analysis]("C:\Users\ELCOT\Pictures\Screenshots\Rider Behaviour Analysis.png")

### Page 3 – Station Performance Analysis

Examines activity at starting and ending stations.

**Analysis included:**
- Top 10 starting stations
- Top 10 ending stations
- Station-level ride activity
- Rider category by station
- Station performance comparison

![Station Performance]("C:\Users\ELCOT\Pictures\Screenshots\Station performance Analysis.png")

### Page 4 – Ride Demand & Time Analysis

Analyzes when rides take place and how demand changes over time.

**Analysis included:**
- Hourly ride demand
- Daily ride patterns
- Monthly ride trends
- Weekday versus weekend demand
- Day-and-hour demand patterns

![Ride Demand & Time Analysis]("C:\Users\ELCOT\Pictures\Screenshots\Ride demand & Time analysis.png")

### Page 5 – Bike & Route Performance

Explores bike usage and route activity.

**Analysis included:**
- Ride distribution by bike type
- Bike type usage by rider category
- Popular routes
- Average ride duration by bike type
- Route-level comparison

![Bike & Route Performance]("C:\Users\ELCOT\Pictures\Screenshots\Bike type & Route Analysis.png")

## 11. Business Questions

The report is designed to explore questions such as:

1. What is the overall ride volume in the selected period?
2. How are rides distributed between members and casual riders?
3. How does ride activity change from month to month?
4. How does usage differ between weekdays and weekends?
5. During which hours is ride activity higher?
6. Which starting and ending stations have the highest ride activity?
7. How is usage distributed across bike types?
8. How do ride duration patterns differ by rider category?
9. Which station-to-station routes are used more frequently?

## 12. Business Recommendations

The dashboard can help explore opportunities such as:

- Reviewing bike availability at stations with higher ride activity.
- Planning bike redistribution using observed time and station patterns.
- Evaluating membership campaigns for casual riders.
- Considering time-based demand when planning operations.
- Reviewing bike-type usage to inform fleet planning.
- Monitoring station and route activity over time.

Recommendations should be finalized using the actual values and patterns displayed in the completed dashboard. No peak hour, top station, or leading bike type is assumed in this README.

## 13. Repository Structure

```text
lyft-urban-mobility-intelligence/
│
├── Dataset/
│   └── Lyft_Cleaned_Data_Sample_10000.csv
│
├── SQL/
│   └── MySQL_Queries.sql
│
├── PowerBI/
│   └── Lyft_Urban_Mobility.pbix
│
├── Dashboard_Screenshots/
│   ├── 01_Executive_Overview.png
│   ├── 02_Rider_Behaviour_Analysis.png
│   ├── 03_Station_Performance.png
│   ├── 04_Ride_Demand_Time_Analysis.png
│   └── 05_Bike_Route_Performance.png
│
├── Documentation/
│   └── Project_Report.pdf
│
└── README.md
```

> The folder and file names above are a suggested repository structure. Update them to match the files you actually commit. The cleaned 10,000-row CSV is a sample for sharing and is not a replacement for the full source dataset.

## 14. Project Deliverables

- MySQL database containing monthly trip tables.
- SQL scripts for database creation, import, and validation.
- Cleaned and transformed reporting data.
- Power BI report with five dashboard pages.
- 13 DAX measures.
- Cleaned sample CSV for reference.
- Project documentation and dashboard screenshots.

## 15. Limitations & Future Enhancements

### Limitations

- The analysis is limited to the available January–November 2026 data.
- Some station fields contain missing values, represented as `Unknown` after cleaning.
- Duplicate ride IDs and zero or negative ride durations require consideration during interpretation.
- The analysis is limited to the fields available in the source data.
- The shared cleaned CSV may be a sample rather than the complete dataset.

### Future enhancements

- Forecast ride demand using time-series or machine-learning methods.
- Add geographic analysis of station activity.
- Integrate weather and other external factors.
- Develop automated data refresh workflows.
- Extend the analysis to additional months as data becomes available.

## 16. How to Use This Repository

1. Clone or download this repository.
2. Review the SQL scripts and update local file paths if you want to reproduce the imports.
3. Obtain the source CSV files from the official Bay Wheels data archive.
4. Create the MySQL database and import the monthly datasets.
5. Open the Power BI report, if the PBIX file is included.
6. Update the MySQL connection settings to match your local environment.
7. Explore the five dashboard pages and supporting screenshots.

## 17. References

- [Bay Wheels Official Trip Data Archive](https://s3.amazonaws.com/baywheels-data/index.html)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [Microsoft Power BI Documentation](https://learn.microsoft.com/power-bi/)
- [Power Query Documentation](https://learn.microsoft.com/power-query/)

## 18. Author

## Author

**Priyadharshini T**  
**Student Code:** AF05363055  
**Training Organization:** Anudip Foundation  
**Course:** ANP-D8286 Data and Business Analyst with AI  
**Project:** Lyft – Urban Mobility Intelligence
---

⭐ If you find this project useful, feel free to explore the repository.

**Lyft – Urban Mobility Intelligence**  
*Turning Bike-Sharing Data into Meaningful Business Insights.*
