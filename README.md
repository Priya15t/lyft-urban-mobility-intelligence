# Lyft – Urban Mobility Intelligence

An end-to-end data analytics project exploring Bay Wheels bike-sharing trips in the San Francisco Bay Area. The project uses **MySQL** to store and validate monthly trip data and **Microsoft Power BI** to clean, transform, model, analyze, and visualize ride activity.

> **Project domain:** Urban Mobility and Transportation Analytics  
> **Company / service:** Lyft, Inc. – Bay Wheels  
> **Dataset period:** January 2026 – November 2026

---

## Project Details

| Field | Details |
|---|---|
| **Project Name** | `lyft-urban-mobility-intelligence` |
| **Student Code** | AF05363055 |
| **Student Name** | Priyadharshini T |
| **Training Organization** | Anudip Foundation |
| **Course** | ANP-D8286 Data and Business Analyst with AI |
| **Database** | MySQL |
| **Visualization Tool** | Microsoft Power BI |
| **Other Technologies** | Power Query, DAX, MySQL Workbench, CSV |

---

## 1. Project Overview

Lyft – Urban Mobility Intelligence analyzes bike-sharing trip records from the Bay Wheels service. It examines ride patterns, customer behaviour, station performance, trip duration, bicycle usage, and changes in demand over time.

The project brings together **11 monthly CSV datasets** covering January to November 2026. The monthly files are imported into MySQL tables, validated, and connected to Power BI. In Power Query, the monthly tables are appended into a consolidated query named `All_Trips`, then cleaned and transformed for analysis.

The final Power BI report contains **five interactive dashboard pages** designed to support business understanding and data-driven operational decisions.

## 2. Business Problem

Bike-sharing services generate large volumes of trip records. Raw data alone can make it difficult to understand customer usage, station activity, demand patterns, and operational performance.

This project applies a structured analytics workflow to organize and analyze trip data, compare member and casual riders, identify commonly used stations and routes, and explore demand across different times and months.

## 3. Project Objectives

- Collect and organize monthly Bay Wheels trip datasets.
- Create a structured MySQL database and monthly tables.
- Import and validate the CSV records.
- Consolidate monthly data into one analytical dataset.
- Identify missing station information and duplicate ride IDs.
- Calculate and validate trip duration.
- Analyze customer behaviour, ride demand, stations, bicycles, and routes.
- Develop key performance indicators using DAX.
- Build interactive Power BI dashboards.
- Present business insights and operational recommendations.

## 4. Dataset Information

- **Source:** Bay Wheels official data archive.
- **Format:** CSV.
- **Period:** January 2026 to November 2026.
- **Number of monthly files:** 11.
- **Original columns:** 13.

### Monthly files

| Month | Dataset filename |
|---|---|
| January | `202601-baywheels-tripdata.csv` |
| February | `202602-baywheels-tripdata.csv` |
| March | `202603-baywheels-tripdata.csv` |
| April | `202604-baywheels-tripdata.csv` |
| May | `202605-baywheels-tripdata.csv` |
| June | `202606-baywheels-tripdata.csv` |
| July | `202607-baywheels-tripdata.csv` |
| August | `202608-baywheels-tripdata.csv` |
| September | `202609-lyftbikes-tripdata.csv` |
| October | `202610-baywheels-tripdata.csv` |
| November | `202611-baywheels-tripdata.csv` |

### Dataset columns

| Column | Description |
|---|---|
| `ride_id` | Identifier assigned to a ride |
| `rideable_type` | Type of bicycle used |
| `started_at` | Ride start date and time |
| `ended_at` | Ride end date and time |
| `start_station_name` | Starting station name |
| `start_station_id` | Starting station identifier |
| `end_station_name` | Ending station name |
| `end_station_id` | Ending station identifier |
| `start_lat` | Starting latitude |
| `start_lng` | Starting longitude |
| `end_lat` | Ending latitude |
| `end_lng` | Ending longitude |
| `member_casual` | Customer membership category |

### Monthly record counts

The project documentation reports the following imported record counts:

| Month | Records |
|---|---:|
| January | 371,134 |
| February | 370,839 |
| March | 526,277 |
| April | 486,327 |
| May | 532,967 |
| June | 560,299 |
| July | 585,287 |
| August | 591,798 |
| September | 607,780 |
| October | 677,900 |
| November | 469,832 |

> Confirm the final combined record count directly in MySQL before publishing a final total.

## 5. Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| **MySQL** | Database creation, data storage, and SQL validation |
| **MySQL Workbench** | SQL query execution and database management |
| **Microsoft Power BI Desktop** | Interactive dashboard development and reporting |
| **Power Query** | Data cleaning, appending, and transformation |
| **DAX** | KPI and analytical measure development |
| **CSV** | Source dataset format |

## 6. Project Workflow

1. **Data collection:** Downloaded 11 monthly CSV files from the Bay Wheels data archive.
2. **Database development:** Created the `lyft_urban_mobility` MySQL database and monthly tables.
3. **Data import:** Imported each CSV file into its corresponding monthly table.
4. **Data validation:** Checked table structures, record counts, and sample records.
5. **Database connection:** Connected MySQL to Power BI Desktop.
6. **Data consolidation:** Appended the 11 monthly tables into the `All_Trips` query.
7. **Data cleaning:** Addressed missing station values and reviewed ride duration and duplicate ride IDs.
8. **Data modelling:** Created date, time, day, month, day-type, and route columns.
9. **DAX development:** Created measures for ride activity, customer categories, duration, stations, and data quality.
10. **Dashboard development:** Designed five Power BI report pages.
11. **Business analysis:** Used the dashboard to explore usage patterns and develop recommendations.

## 7. MySQL Database Development

A database named `lyft_urban_mobility` was created to store the monthly trip records.

```sql
CREATE DATABASE lyft_urban_mobility;

USE lyft_urban_mobility;
```

A separate table was created for each month. The January table used the original 13-column dataset structure:

```sql
CREATE TABLE january_trips (
    ride_id VARCHAR(50),
    rideable_type VARCHAR(50),
    started_at DATETIME,
    ended_at DATETIME,
    start_station_name VARCHAR(255),
    start_station_id VARCHAR(50),
    end_station_name VARCHAR(255),
    end_station_id VARCHAR(50),
    start_lat DOUBLE,
    start_lng DOUBLE,
    end_lat DOUBLE,
    end_lng DOUBLE,
    member_casual VARCHAR(50)
);
```

The remaining monthly tables were created with the same structure. For example:

```sql
CREATE TABLE february_trips LIKE january_trips;
```

### Importing CSV data

`LOAD DATA LOCAL INFILE` was used to load each monthly CSV file into its matching table. Example:

```sql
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
```

Update the file path and destination table for each monthly file. The example path is specific to the original project environment and should be changed to the location of the CSV files on your computer.

### Data validation queries

```sql
-- List database tables
SHOW TABLES;

-- Inspect a table structure
DESCRIBE january_trips;

-- Check the number of imported records
SELECT COUNT(*)
FROM january_trips;

-- Preview sample records
SELECT *
FROM january_trips
LIMIT 10;
```

The same validation process was followed for all monthly tables.

## 8. Data Cleaning and Transformation

Power BI Power Query Editor was used to combine and prepare the monthly data.

### Key preparation steps

- Connected Power BI Desktop to the MySQL database.
- Selected the 11 monthly tables.
- Appended the monthly tables into one query named `All_Trips`.
- Replaced missing values in `start_station_name`, `start_station_id`, `end_station_name`, and `end_station_id` with `"Unknown"`.
- Created station reference and lookup queries to support station analysis and duplicate checking.
- Kept the helper lookup query's **Enable Load** setting turned off.
- Grouped records by `ride_id` to identify duplicate IDs.

### Duplicate ride ID validation

The validation identified **35 duplicated ride IDs**, with each identified ID appearing twice. These records were reviewed rather than automatically deleted, because duplicate identifiers should be investigated before deciding whether a record is invalid.

### Ride duration calculation

A `ride_duration_minutes` column was created in Power Query using:

```powerquery
Duration.TotalMinutes([ended_at] - [started_at])
```

The calculated values were rounded to two decimal places.

The project documentation reports the following duration validation results:

| Duration category | Records |
|---|---:|
| Zero duration | 531 |
| Negative duration | 104 |
| Positive duration | 5,779,805 |

The reported average positive ride duration during the cleaning process was approximately **12.52 minutes**. Zero and negative duration records were excluded from the average valid ride duration calculation.

## 9. Power BI Data Modelling

Calculated columns were created to support time-based, customer-based, and route-based analysis.

| Calculated column | Purpose |
|---|---|
| `Start Date` | Extracts the ride date |
| `Start Hour` | Extracts the hour when the ride started |
| `Day Name` | Identifies the weekday |
| `Day Number` | Provides the numerical weekday order |
| `Month Name` | Identifies the month |
| `Month Number` | Provides chronological month sorting |
| `Month Year` | Supports month-and-year trend analysis |
| `Day Type` | Categorizes days as weekday or weekend |
| `Route` | Combines starting and ending stations |

`Day Name` was sorted by `Day Number`, and `Month Name` was sorted by `Month Number` to maintain chronological order in visuals.

## 10. DAX Measures and KPIs

A separate table named `All Measures` was created to organize the project's **13 DAX measures**.

| No. | Measure | Analytical purpose |
|---:|---|---|
| 1 | `Total Rides` | Counts all records in the consolidated dataset |
| 2 | `Unique Rides` | Counts distinct ride IDs |
| 3 | `Member Rides` | Counts rides by registered members |
| 4 | `Casual Rides` | Counts rides by casual customers |
| 5 | `Member Ride %` | Calculates the percentage of member rides |
| 6 | `Casual Ride %` | Calculates the percentage of casual rides |
| 7 | `Average Ride Duration` | Calculates average positive ride duration |
| 8 | `Valid Duration Rides` | Counts rides with positive duration |
| 9 | `Zero Duration Rides` | Counts rides with zero duration |
| 10 | `Negative Duration Rides` | Counts rides with negative duration |
| 11 | `Total Start Stations` | Counts distinct known starting stations |
| 12 | `Total End Stations` | Counts distinct known ending stations |
| 13 | `Blank Ride IDs` | Counts records with missing ride IDs |

### Example DAX calculations

```dax
Total Rides =
COUNTROWS('All_Trips')
```

```dax
Unique Rides =
DISTINCTCOUNT('All_Trips'[ride_id])
```

```dax
Member Rides =
CALCULATE(
    [Total Rides],
    'All_Trips'[member_casual] = "member"
)
```

```dax
Casual Rides =
CALCULATE(
    [Total Rides],
    'All_Trips'[member_casual] = "casual"
)
```

```dax
Member Ride % =
DIVIDE(
    [Member Rides],
    [Total Rides],
    0
)
```

```dax
Casual Ride % =
DIVIDE(
    [Casual Rides],
    [Total Rides],
    0
)
```

```dax
Average Ride Duration =
CALCULATE(
    AVERAGE('All_Trips'[ride_duration_minutes]),
    'All_Trips'[ride_duration_minutes] > 0
)
```

```dax
Valid Duration Rides =
CALCULATE(
    [Total Rides],
    'All_Trips'[ride_duration_minutes] > 0
)
```

```dax
Zero Duration Rides =
CALCULATE(
    [Total Rides],
    'All_Trips'[ride_duration_minutes] = 0
)
```

```dax
Negative Duration Rides =
CALCULATE(
    [Total Rides],
    'All_Trips'[ride_duration_minutes] < 0
)
```

```dax
Total Start Stations =
CALCULATE(
    DISTINCTCOUNT('All_Trips'[start_station_name]),
    'All_Trips'[start_station_name] <> "Unknown"
)
```

```dax
Total End Stations =
CALCULATE(
    DISTINCTCOUNT('All_Trips'[end_station_name]),
    'All_Trips'[end_station_name] <> "Unknown"
)
```

```dax
Blank Ride IDs =
COALESCE(
    CALCULATE(
        COUNTROWS('All_Trips'),
        ISBLANK('All_Trips'[ride_id])
    ),
    0
)
```

## 11. Power BI Dashboard

The Power BI report contains **five analytical pages**. Common slicers allow users to explore the data by `Month Year`, `Rider Type`, and `Bike Type`.

### Page 1 – Executive Overview

Provides a high-level summary of bike-sharing performance.

**Dashboard Screenshot**

![Executive Overview](./Screenshort/executive-overview.png)

**KPIs**
- Total Rides
- Member Rides
- Casual Rides
- Member Ride Percentage
- Casual Ride Percentage
- Average Ride Duration

**Visuals**
- Monthly Ride Trend
- Member vs Casual Distribution
- Rides by Day of Week
- Bike Type Distribution

### Page 2 – Rider Behaviour Analysis

Compares how member and casual customers use the service.

**Dashboard Screenshot**

![Rider Behaviour Analysis](./Screenshort/rider-behaviour.png.png)

**Visuals**
- Rides by Day of Week and Rider Type
- Weekday vs Weekend Usage
- Hourly Ride Distribution by Rider Type
- Average Ride Duration by Rider Type
- Monthly Rides by Rider Type

### Page 3 – Station Performance

Explores station-level ride activity and demand concentration.

**Dashboard Screenshot**

![Station Performance](./Screenshort/station-performance.png.png)

**Visuals**
- Top 10 Starting Stations
- Top 10 Ending Stations
- Rider Type by Station
- Station Performance Table
- Geographic Station Map, if implemented

### Page 4 – Ride Demand and Time Analysis

Examines when customers use the bike-sharing service.

**Dashboard Screenshot**

![Ride Demand and Time Analysis](./Screenshort/ride-demand-time-analysis.png.png)

**Visuals**
- Hourly Ride Distribution
- Daily Ride Distribution
- Monthly Ride Trend
- Weekday vs Weekend Analysis
- Day and Hour Demand Heatmap

### Page 5 – Bike and Route Performance

Explores bicycle usage and frequently travelled routes.

**Dashboard Screenshot**

![Bike Type and Route Analysis](./Screenshort/bike-route-performance.png.png)

**Visuals**
- Bike Type Distribution
- Bike Type by Rider Category
- Top Routes
- Average Ride Duration by Bike Type
- Route Performance Table

## 12. Business Insights and Recommendations

The dashboard supports analysis of the following areas:

- **Customer behaviour:** Compare member and casual rider activity and usage patterns.
- **Time-based demand:** Explore differences across months, weekdays, weekends, and hours.
- **Station performance:** Identify frequently used starting and ending stations.
- **Bicycle usage:** Compare usage across bicycle types.
- **Trip duration:** Understand ride duration and differences between customer categories.

### Recommendations

1. **Improve bike availability:** Monitor high-demand stations and maintain suitable bicycle availability.
2. **Support membership growth:** Study casual rider behaviour and consider appropriate membership promotion strategies.
3. **Plan around demand:** Use hourly and daily ride patterns to support operational planning.
4. **Improve station management:** Review frequently used stations to guide bicycle distribution.
5. **Optimize bicycle allocation:** Monitor bicycle type usage to support resource allocation.
6. **Monitor data quality:** Regularly validate ride IDs, station details, and trip duration values.

> **Note:** Add specific numerical findings—such as peak months, busiest hours, top stations, and most-used bicycle types—only after verifying the actual Power BI dashboard results. The project document describes the analysis areas but does not provide those final chart values.

## 13. Project Deliverables

- 11 monthly CSV datasets.
- MySQL database: `lyft_urban_mobility`.
- 11 monthly MySQL tables.
- Consolidated Power BI query: `All_Trips`.
- Cleaned and transformed analytical dataset.
- Calculated columns for time and route analysis.
- 13 DAX measures.
- Five Power BI dashboard pages.
- Business insights and recommendations.
- Project documentation.

## 14. Project Limitations

- The analysis covers January to November 2026 only.
- Results depend on the completeness and accuracy of the available trip records.
- Missing station information may limit some station-level analysis.
- Duplicate ride IDs require investigation before deciding whether records are invalid.
- Zero and negative ride durations require data quality review.
- The analysis uses historical trip records and does not provide real-time bicycle availability.

## 15. Future Enhancements

- Integrate additional monthly and yearly datasets.
- Develop predictive models for ride demand forecasting.
- Extend geographic analysis of station-level demand.
- Automate monthly data imports and dashboard refreshes.
- Explore customer segmentation using machine learning.
- Analyze seasonal patterns across multiple years.
- Use predictive analytics to support operational planning.

## 16. Repository Structure

The following is a suggested structure for organizing the project files in GitHub. Adjust it to match the files you actually publish.

```text
lyft-urban-mobility-intelligence/
│
├── data/
│   └── raw/
│       └── monthly CSV files
│
├── sql/
│   ├── create_database.sql
│   ├── create_tables.sql
│   ├── import_data.sql
│   └── validation_queries.sql
│
├── power-bi/
│   └── lyft_urban_mobility_dashboard.pbix
│
├── screenshots/
│   ├── executive-overview.png
│   ├── rider-behaviour.png
│   ├── station-performance.png
│   ├── ride-demand-time-analysis.png
│   └── bike-route-performance.png
│
├── documentation/
│   └── project-documentation.pdf
│
└── README.md
```

**Data note:** The raw monthly CSV files may be large. If you do not publish them in this repository, explain how to obtain them from the official Bay Wheels data archive. Do not commit private, restricted, or unnecessarily large files.

## 17. Getting Started

To explore or reproduce the project:

1. Download the monthly Bay Wheels CSV files for January–November 2026 from the official data archive.
2. Install MySQL Server and MySQL Workbench.
3. Create the `lyft_urban_mobility` database.
4. Create the 11 monthly tables using the dataset's 13-column structure.
5. Import each CSV file into its corresponding table. Update the file paths in the import statements for your environment.
6. Run SQL validation queries to check table structures and record counts.
7. Install Power BI Desktop and connect it to the MySQL database.
8. Append the monthly tables in Power Query into `All_Trips`.
9. Apply the documented cleaning and transformation steps.
10. Create the calculated columns and DAX measures.
11. Open or build the Power BI report and review its five dashboard pages.

## 18. References

1. [Bay Wheels Official Data Archive](https://s3.amazonaws.com/baywheels-data/index.html)
2. [Lyft Official Website](https://www.lyft.com/)
3. [MySQL Documentation](https://dev.mysql.com/doc/)
4. [Microsoft Power BI Documentation](https://learn.microsoft.com/power-bi/)
5. [Microsoft DAX Documentation](https://learn.microsoft.com/dax/)

## Author

Priyadharshini T\
**Training Organization:** Anudip Foundation\
**Course:** ANP-D8286 Data and Business Analyst with AI\
**Student Code:** AF05363055

---

## Project Outcome

Lyft – Urban Mobility Intelligence demonstrates an end-to-end data analytics workflow using MySQL and Microsoft Power BI. It covers data collection, database development, validation, cleaning, transformation, data modelling, DAX measure development, and interactive dashboard creation.

The project applies SQL, Power Query, DAX, data visualization, and business analysis techniques to explore customer behaviour, ride demand, station performance, bicycle usage, and trip duration.

