# Airline Booking Analytics

Which routes have the highest share of cancelled bookings among routes leaving the same airport?

This portfolio project uses synthetic data inspired by the schema of an airline database exercise. It contains no passenger records or contact information. All results describe the demo dataset only.

- **pandas** parses dates, normalizes booking statuses and removes exact duplicates. It checks primary keys, date validity and references before loading.
- **SQLite** joins three tables, calculates cancellation rates with CTEs and ranks routes within each origin airport with `DENSE_RANK()`.
- **Matplotlib** plots the rates and shows each route's booking count.

A cancellation rate is cancelled bookings divided by all booking records in the dataset, including pending bookings. Routes with fewer than 20 bookings are excluded from the ranking. Ties share a rank. This is a descriptive metric, since pending bookings can still change status.

## Run locally

From the project directory:

```sh
python -m pip install -r requirements.txt
python -m notebook
```

Open `analysis.ipynb` and run all cells. SQLite runs in memory.

## Optional extension

Compare cancellation rates by departure week with a weekly CTE and `LAG()`, keeping sample sizes visible. For an operational time series, establish when each cancellation happened first. The current synthetic data records booking status and scheduled departure date only.
