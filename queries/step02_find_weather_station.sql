-- Step 2: Find Your Weather Station
SELECT
  usaf,
  name,
  country,
  state
FROM `bigquery-public-data.noaa_gsod.stations`
WHERE name LIKE '%LA GUARDIA%'
  AND country = 'US';
