-- Step 5: Rides Per Day
-- 

SELECT
  DATE(starttime) AS ride_date,
  COUNT(*) AS num_rides
FROM `bigquery-public-data.new_york_citibike.citibike_trips`
WHERE starttime IS NOT NULL
GROUP BY ride_date
ORDER BY ride_date;
