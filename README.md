# Airline Booking Analytics

Which routes have the highest share of cancelled bookings within each departure airport, and where did that share rise most in the latest departure week?

This portfolio project uses synthetic data inspired by the schema of an airline database exercise. It contains no passenger records or contact information. All results describe the demo dataset only.

- **pandas** parses dates, normalizes booking statuses and removes exact duplicates. It checks primary keys, date validity and references before loading.
- **SQLite** joins three tables, calculates cancellation rates with CTEs and ranks routes within each origin airport with `DENSE_RANK()`. A second query aggregates by Monday-start departure week and uses `LAG()` to compare consecutive weeks.
- **Matplotlib** plots the rates and shows each route's booking count. A second chart displays weekly route trends.

A cancellation rate is cancelled bookings divided by all booking records in the dataset, including pending bookings. Routes with fewer than 20 bookings are excluded from the ranking. Ties share a rank. This is a descriptive metric, since pending bookings can still change status.

## Run locally

From the project directory:

```sh
python -m pip install -r requirements.txt
python -m notebook
```

Open `analysis.ipynb` and run all cells. SQLite runs in memory.

## Weekly comparison

The notebook ranks the largest increases in the latest scheduled departure week. Changes are expressed in percentage points. A change is reported only when the previous calendar week is present and both weeks have at least 20 bookings. The source has a scheduled departure date and a booking status, so this analysis groups bookings by the week their flight was scheduled to depart.
