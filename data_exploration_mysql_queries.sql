-- Exploratory Data Analysis

SELECT *
FROM monthly;

-- 1. DATA UNDERSTANDING
-- Check Dataset Structure
SELECT *
FROM monthly
LIMIT 10;

-- 2. DATA CLEANING
-- Check Missing Values
SELECT *
FROM monthly
WHERE Mean IS NULL;

-- Check Duplicates
SELECT Source, Year, COUNT(*)
FROM monthly
GROUP BY Source, Year
HAVING COUNT(*) > 1;

-- Convert Date Format
ALTER TABLE monthly
MODIFY COLUMN Year DATE;

-- Convert Year into a Proper MySQL DATE for easier analysis
-- Step 1: Create a new DATE column
ALTER TABLE monthly
ADD COLUMN New_Date DATE;
-- Step 2: Populate the new column
UPDATE monthly
SET New_Date = STR_TO_DATE(
    CONCAT(Year, '-01'),
    '%Y-%m-%d'
);
-- Step 3: Verify the conversion
SELECT Year, New_Date
FROM monthly
LIMIT 10;
-- Step 4: Replace the old column
ALTER TABLE monthly
DROP COLUMN Year;
ALTER TABLE monthly
CHANGE COLUMN New_Date Year DATE;

-- 4. DESCRIPTIVE STATISTICS
-- Average Temperature Anomaly
SELECT ROUND(AVG(Mean),3)
AS Average_Anomaly
FROM monthly; -- 0.005
-- Minimum and Maximum
SELECT
MIN(Mean) AS Lowest_Temperature,
MAX(Mean) AS Highest_Temperature
FROM monthly; -- L -1.04, H 1.48

-- 5. TREND ANALYSIS
-- Annual Temperature Trend
SELECT
YEAR(Year) AS Year,
ROUND(AVG(Mean),3) AS Avg_Temp
FROM monthly
GROUP BY YEAR(Year)
ORDER BY Year; -- linear

-- 6. DECADE ANALYSIS
-- Compare Decades
SELECT
CONCAT(FLOOR(YEAR(Year)/10)*10,'s') AS Decade,
ROUND(AVG(Mean),3) AS Avg_Anomaly
FROM monthly
GROUP BY Decade
ORDER BY Decade; -- linear

-- 7. WARMEST YEARS
SELECT
YEAR(Year) AS Year,
ROUND(AVG(Mean),3) AS Avg_Anomaly
FROM monthly
GROUP BY YEAR(Year)
ORDER BY Avg_Anomaly DESC
LIMIT 10; -- it shows a strong long-term warming trend with a sharp recent increase, especially from 2023 onward, peaking in 2024.

-- 8. COOLEST YEARS
SELECT
YEAR(Year) AS Year,
ROUND(AVG(Mean),3) AS Avg_Anomaly
FROM monthly
GROUP BY YEAR(Year)
ORDER BY Avg_Anomaly ASC
LIMIT 10; -- linear

-- 9. MONTHLY PATTERN ANALYSIS
-- Which Months Are Warmest
SELECT
MONTHNAME(Year) AS Month,
ROUND(AVG(Mean),3) AS Avg_Anomaly
FROM monthly
GROUP BY MONTHNAME(Year); -- linear

-- 10. TEMPERATURE CHANGE EVERYTIME
SELECT
YEAR(MIN(Year)) AS Start_Year,
YEAR(MAX(Year)) AS End_Year,
ROUND(
MAX(Mean)-MIN(Mean),
3
) AS Temperature_Change
FROM monthly; -- start: 1850	end: 2026	temp change: 2.52

-- 11. OUTLIER DETECTION
SELECT *
FROM monthly
WHERE Mean >
(
SELECT AVG(Mean)+2*STDDEV(Mean)
FROM monthly
); -- unusually warm months: 9/1/2023	1.41405

-- 12. KEY FINDINGS SECTION

-- Global temperature anomalies show a clear upward trend since the late 19th century.
-- The warmest years occur predominantly in recent decades.
-- Average temperature anomalies have increased significantly since 1880.
-- Recent decades exhibit consistently positive anomalies.
-- Evidence strongly supports long-term global warming.