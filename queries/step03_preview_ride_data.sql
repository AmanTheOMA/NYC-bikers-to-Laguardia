-- Step 3:  Pull starttime, stoptime, and tripduration for 10 trips.

SELECT
  starttime,
  stoptime,
  tripduration
FROM `bigquery-public-data.new_york_citibike.citibike_trips`
LIMIT 10;
