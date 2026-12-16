-- Sanity Check for Values --

-- total count for rows in places: 3860
SELECT COUNT(*)
FROM places;

-- South Carolina county count: 46
SELECT COUNT(DISTINCT LocationName) 
FROM places;

-- values types for measures: CrdPrv (crude) and AgeAdjPrv (age-adjusted)
SELECT DISTINCT DataValueTypeID
FROM places;

-- filter for age-adjusted prevalence to account for age differences
SELECT *
FROM places
WHERE DataValueTypeID = 'AgeAdjPrv';

-- top 10 counties with highest uninsured rate
SELECT LocationName AS [County], Data_Value AS [Percent]
FROM places
WHERE DataValueTypeID = 'AgeAdjPrv'
	AND MeasureId = 'ACCESS2'
ORDER BY Data_Value DESC LIMIT 10;

-- measure averages for all 46 SC counties
SELECT Short_Question_Text AS [Description], ROUND(AVG(Data_Value), 1) AS [Average], MeasureId AS [Measure] 
FROM places
WHERE DataValueTypeID = 'AgeAdjPrv'
GROUP BY MeasureId;

-- measure averages between metro and nonmetro counties
SELECT FIPS, LocationID, MeasureID, Data_Value,
CASE
	WHEN RUCC_2023 <= 3 THEN 'Metro'
	WHEN RUCC_2023 >= 4 THEN 'Nonmetro'
END AS Status
FROM rucc
INNER JOIN places
	ON rucc.FIPS = places.LocationID
WHERE DataValueTypeID = 'AgeAdjPrv';
	
-- display each county with value for each measure
CREATE VIEW IF NOT EXISTS county_wide AS
SELECT LocationName AS 'County',
	MAX(CASE WHEN MeasureId = 'ACCESS2' THEN Data_Value ELSE 0 END) AS 'Lack of Insurance',
 	MAX(CASE WHEN MeasureId = 'DEPRESSION' THEN Data_Value ELSE 0 END) AS 'Depression',
	MAX(CASE WHEN MeasureId = 'MHLTH' THEN Data_Value ELSE 0 END) AS 'Self-Reported Mental Distress'
FROM places
WHERE DataValueTypeID = 'AgeAdjPrv'
GROUP BY LocationName;


-- top 10 counties in South Carolina ordered by lack of sleep with self-reported mental distress
SELECT LocationName AS 'County',
	MAX(CASE WHEN MeasureId = 'SLEEP' THEN Data_Value ELSE 0 END) AS 'Lack of Sleep',
	MAX(CASE WHEN MeasureId = 'MHLTH' THEN Data_Value ELSE 0 END) AS 'Self-Reported Mental Distress'
FROM places
WHERE DataValueTypeID = 'AgeAdjPrv'
GROUP BY LocationName
ORDER BY "Lack of Sleep" DESC
LIMIT 10;	

