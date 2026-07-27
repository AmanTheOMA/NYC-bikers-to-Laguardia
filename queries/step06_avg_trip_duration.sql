-- Step 6: Add Average Trip Duration
-- Extend Step 5: average trip length in MINUTES per day.

SELECT
  DATE(starttime) AS ride_date,
  COUNT(*) AS num_rides,
  AVG(tripduration) / 60 AS avg_duration_min
FROM `bigquery-public-data.new_york_citibike.citibike_trips`
WHERE starttime IS NOT NULL
GROUP BY ride_date
ORDER BY ride_date;
