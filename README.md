# Citi Bike Ridership Model

A data science project that joins NYC Citi Bike trip data with LaGuardia Airport weather observations to build a daily ridership dataset and predict how many rides to expect on a given day from calendar and weather alone.

## Repository Structure

| Folder / File | Contents                                                                        |
| ------------- | ------------------------------------------------------------------------------- |
| `code/`       | Jupyter notebooks: `eda.ipynb`, `preprocessing.ipynb`, `model.ipynb`            |
| `data/`       | Raw `citibike_weather_daily.csv` and cleaned `citibike_weather_daily_clean.csv` |
| `queries/`    | SQL scripts used to build the dataset in BigQuery                               |
| `docs/`       | Data dictionary and supporting notes                                            |

## Model Write-Up

Ops asked for a morning forecast of Citi Bike rides using only the calendar and a weather forecast. I answered with a linear regression on about 1,610 daily rows (July 2013-May 2018) joining Citi Bike trips to NOAA GSOD weather at LaGuardia.

**Data quality.**
The export was not clean. `ride_date` loaded as text, not as date, so I parsed it with `pd.to_datetime`. NOAA's missing-precipitation code `99.99` appeared once (2016-02-11); I converted it to NaN and imputed 0 - one hole, and most days already have zero rain, so dropping the whole day would waste a valid ridership observation. Temperatures and wind had no 9999.9 / 999.9 sentinels. The date span also hides **186 missing calendar days**, clustered in late 2016-early 2017. Those gaps come from the ride side of the inner join (incomplete Citi Bike history), not from weather going dark for months.

**Features.**
I kept only inputs knowable before the day starts: mean temperature (`temp_f`), precipitation, wind, day-of-week indicators, and a `days_since_start` trend. I dropped `avg_duration_min` (derived from that day's rides) and did not stack `max_temp_f` / `min_temp_f` with `temp_f` - the three move together and would inflate coefficient variance. Day-of-week was one-hot encoded with `drop_first=True` so Friday is the baseline. The trend feature addresses EDA's clear finding that July 2017 is not July 2013 even at identical weather: the system grew. Stretch features included `temp_f_sq` (ridership flattens on the hottest days) and a `rained` flag.

**Performance.**
The core model reaches roughly **train R^2 0.73 / test R^2 0.74**, with test **MAE ≈ 7,000 rides** and **RMSE ≈ 8,800**. In ops language: a typical day's prediction is off by about seven thousand rides; the RMSE-MAE gap means a few bad days (holidays, storms, gap-adjacent periods) dominate the worst errors. Coefficients match EDA: warmer days add hundreds of rides per °F, each inch of rain costs on the order of four thousand rides, weekends are well below weekdays, and the trend slope is positive. Adding `temp_f_sq` nudged test R^2 up by about 0.01 - a small gain for the curved temperature relationship.

**Biggest weakness.**
The model has no holiday, special event, or service disruption signal, and it cannot see supply side shocks (station expansions, bike shortages) except through a smooth time trend. Residuals still show structure on anomalous days. The next data I would want: a US-holidays / major-events calendar, station and bike fleet counts over time, and - if allowed for a richer forecast - short horizon lag weather already in the morning forecast. Those would shrink the bad day tail that currently inflates RMSE.
