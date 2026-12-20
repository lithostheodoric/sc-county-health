-- county_wide: one row per SC county, one column per measure,
-- plus the county FIPS code and its USDA rural-urban label.
-- Age-adjusted prevalence only, so counties with older populations
-- aren't penalized just for their age mix.

DROP VIEW IF EXISTS county_wide;

CREATE VIEW county_wide AS
SELECT
    places.LocationID AS "FIPS",
    places.LocationName AS "County",
    rucc.RUCC_2023 AS "RUCC 2023",
    CASE
        WHEN rucc.RUCC_2023 <= 3 THEN 'Metro'
        ELSE 'Nonmetro'
    END AS "Status",
    MAX(CASE WHEN places.MeasureId = 'ACCESS2' THEN places.Data_Value END) AS "Lack of Insurance",
    MAX(CASE WHEN places.MeasureId = 'DEPRESSION' THEN places.Data_Value END) AS "Depression",
    MAX(CASE WHEN places.MeasureId = 'MHLTH' THEN places.Data_Value END) AS "Self-Reported Mental Distress"
FROM places
INNER JOIN rucc
    ON rucc.FIPS = places.LocationID
WHERE places.DataValueTypeID = 'AgeAdjPrv'
GROUP BY places.LocationID, places.LocationName, rucc.RUCC_2023;

-- check: should return 46 rows, with no blank measure columns
SELECT Status, COUNT(*) AS Counties
FROM county_wide
GROUP BY Status;
