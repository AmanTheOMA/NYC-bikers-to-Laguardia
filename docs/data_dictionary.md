# Data Dictionary — `citibike_weather_daily.csv`

One row per calendar day. Built by joining daily Citi Bike trip aggregates with LaGuardia Airport (USAF `725030`) weather observations.

| Column | Type | Description |
|---|---|---|
| `ride_date` | DATE | Calendar date of rides (YYYY-MM-DD) |
| `num_rides` | INTEGER | Total number of Citi Bike trips that day |
| `avg_duration_min` | FLOAT | Mean trip length in minutes |
| `temp_f` | FLOAT | Mean daily temperature at LaGuardia (°F) |
| `max_temp_f` | FLOAT | Maximum daily temperature (°F) |
| `min_temp_f` | FLOAT | Minimum daily temperature (°F) |
| `wind_speed_knots` | STRING | Mean daily wind speed (knots) |
| `precip_in` | FLOAT | Total daily precipitation (inches) |
| `day_of_week` | STRING | Weekday name (e.g. `Monday`) |
| `month` | INTEGER | Month number (1–12) |

## Source Tables

- `bigquery-public-data.new_york_citibike.citibike_trips`
- `bigquery-public-data.noaa_gsod.gsod20*` (years 2013–2018)
- `bigquery-public-data.noaa_gsod.stations`

## Row Count

~1,610 rows — only dates where both ride data and weather data exist (Citi Bike launched July 2013; public trip table ends May 2018).
