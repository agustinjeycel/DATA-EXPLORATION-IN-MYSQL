# Global Temperature Data Exploration

## Project Overview

This project explores historical global temperature anomalies from 1880 to recent years using data from NASA GISTEMP. The analysis focuses on identifying long-term warming trends, understanding changes in global temperatures over time, and providing data-driven evidence of climate change through exploratory data analysis (EDA).

Using MySQL for data analysis and Excel for visualization, this project transforms raw climate data into meaningful insights that demonstrate how Earth's temperature has evolved over the past century.

---

# Objectives

The primary objectives of this project are:

* Analyze historical global temperature anomalies.
* Identify long-term warming trends from 1880 to recent years.
* Compare average temperature anomalies across decades.
* Determine the warmest and coolest years on record.
* Examine monthly temperature patterns.
* Quantify changes in global temperature over time.
* Develop SQL-based exploratory data analysis skills using a real-world climate dataset.

---

# Dataset Information

### Dataset Source

NASA GISTEMP Global Temperature Data

### Dataset Description

The dataset contains monthly global temperature anomaly measurements. A temperature anomaly represents the difference between the observed temperature and a long-term baseline average.

### Columns
- Source - Temperature data source identifier
- Date - Observation date (Year-Month)
- Mean - Global temperature anomaly (°C)

### Data Preparation

The original dataset stored dates in Year-Month format (YYYY-MM).

To enable date-based analysis in MySQL, dates were converted into the following format:

```text
1850-01 → 1850-01-01
1850-02 → 1850-02-01
1850-03 → 1850-03-01
```

The first day of each month was used as a placeholder date and does not affect the temperature measurements.

---

# Tools Used

### Microsoft Excel

Used for:

* Initial data inspection
* Data formatting
* Data visualization
* Dashboard and chart creation

### MySQL

Used for:

* Data cleaning
* Data validation
* Exploratory Data Analysis (EDA)
* Trend analysis
* Statistical summaries

---

# Data Cleaning

Before conducting the analysis, several data quality checks were performed:

### Data Inspection

* Reviewed dataset structure
* Verified column names and data types
* Confirmed successful data import

### Missing Value Check

* Identified null or missing temperature records

### Duplicate Record Check

* Checked for duplicate observations based on Source and Date

### Date Standardization

* Converted Year-Month values into valid DATE format for SQL analysis

### Data Type Validation

* Date → DATE
* Mean → DECIMAL/FLOAT

---

# Exploratory Data Analysis (EDA)

The following analyses were conducted:

## 1. Dataset Size Analysis

* Calculated total number of records
* Assessed overall dataset scope

## 2. Descriptive Statistics

Analyzed:

* Average temperature anomaly
* Minimum temperature anomaly
* Maximum temperature anomaly

Purpose:

* Understand overall temperature distribution

---

## 3. Annual Temperature Trend Analysis

Calculated average temperature anomalies by year.

Purpose:

* Identify long-term warming trends
* Observe temperature changes over time

Visualization:

* Line Chart

---

## 4. Decadal Temperature Analysis

Grouped data by decade and calculated average anomalies.

Purpose:

* Compare climate conditions across decades
* Evaluate whether recent decades are warmer than earlier decades

Visualization:

* Column Chart

---

## 5. Warmest Years Analysis

Identified the years with the highest average temperature anomalies.

Purpose:

* Determine the warmest years on record
* Assess whether recent years dominate the rankings

Visualization:

* Horizontal Bar Chart

---

## 6. Coolest Years Analysis

Identified the years with the lowest average temperature anomalies.

Purpose:

* Compare historical temperature conditions
* Highlight colder periods in recorded history

Visualization:

* Horizontal Bar Chart

---

## 7. Monthly Temperature Pattern Analysis

Calculated average anomalies by month.

Purpose:

* Identify recurring seasonal patterns
* Explore monthly climate variability

Visualization:

* Bar Chart

---

## 8. Long-Term Temperature Change

Measured the overall change in temperature anomalies between the earliest and most recent observations.

Purpose:

* Quantify long-term warming

---

## 9. Outlier Detection

Identified unusually high temperature anomalies.

Purpose:

* Detect extreme climate events
* Investigate unusual warming periods

---

# Key Insights

Based on the analysis, several important patterns emerged:

### 1. Global Temperatures Show a Clear Upward Trend

Average global temperature anomalies have increased substantially over time, indicating a long-term warming pattern.

### 2. Recent Decades Are the Warmest on Record

Decadal analysis shows that the most recent decades consistently record higher temperature anomalies compared to earlier decades.

### 3. The Warmest Years Occur in the Modern Era

Most of the highest-ranking temperature anomaly years occur in recent decades, suggesting accelerated warming.

### 4. Positive Temperature Anomalies Have Become More Frequent

Recent years show a greater concentration of positive anomalies, reflecting increasing global temperatures.

### 5. Evidence Supports Long-Term Global Warming

Historical temperature records demonstrate a sustained increase in global temperatures over more than a century.

---

# Conclusion

This project demonstrates how exploratory data analysis can be used to investigate historical climate data and uncover meaningful environmental trends.

By analyzing global temperature anomalies from 1880 to recent years, the project reveals a clear and sustained increase in global temperatures over time. The findings support scientific evidence of global warming and highlight the value of data analytics in understanding long-term climate patterns.

Through SQL-based analysis and data visualization, this project transforms raw climate data into actionable insights that contribute to a deeper understanding of climate change.

---

# Skills Demonstrated

### Data Cleaning

* Data validation
* Missing value detection
* Duplicate identification
* Date standardization

### SQL Querying

* Aggregate functions
* Grouping and filtering
* Date functions
* Statistical calculations

### Exploratory Data Analysis (EDA)

* Descriptive analysis
* Trend analysis
* Outlier detection
* Comparative analysis

### Trend Analysis

* Annual trends
* Decadal trends
* Long-term climate patterns

### Data Visualization

* Line charts
* Bar charts
* Trend reporting
* Insight communication

### Climate Data Interpretation

* Temperature anomaly analysis
* Climate trend identification
* Global warming assessment
* Environmental data storytelling
