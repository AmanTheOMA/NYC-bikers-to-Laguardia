-- Step 7: One Station, Six Years of Weather
SELECT
  PARSE_DATE('%Y-%m-%d', CONCAT(year, '-', mo, '-', da)) AS obs_date,
  temp AS temp_f,
  `max` AS max_temp_f,
  `min` AS min_temp_f,
  wdsp AS wind_speed_knots,
  prcp AS precip_in
FROM `bigquery-public-data.noaa_gsod.gsod20*`
WHERE _TABLE_SUFFIX BETWEEN '13' AND '18'
  AND stn = '725030'
ORDER BY obs_date;
