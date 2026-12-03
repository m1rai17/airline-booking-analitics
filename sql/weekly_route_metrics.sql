WITH weekly_totals AS (
    SELECT
        f.origin,
        f.destination,
        DATE(i.departure_date, 'weekday 0', '-6 days') AS week_start,
        COUNT(b.booking_id) AS bookings,
        SUM(CASE WHEN b.status = 'cancelled' THEN 1 ELSE 0 END) AS cancellations
    FROM flight_instances AS i
    JOIN flights AS f ON f.flight_id = i.flight_id
    LEFT JOIN bookings AS b ON b.instance_id = i.instance_id
    GROUP BY f.origin, f.destination, week_start
),
weekly_rates AS (
    SELECT *,
           100.0 * cancellations / NULLIF(bookings, 0) AS cancellation_rate_pct
    FROM weekly_totals
),
previous_week AS (
    SELECT *,
           LAG(week_start) OVER route_weeks AS previous_week_start,
           LAG(bookings) OVER route_weeks AS previous_bookings,
           LAG(cancellation_rate_pct) OVER route_weeks AS previous_rate_pct
    FROM weekly_rates
    WINDOW route_weeks AS (PARTITION BY origin, destination ORDER BY week_start)
)
SELECT origin, destination, week_start, bookings, cancellations,
       cancellation_rate_pct, previous_bookings, previous_rate_pct,
       CASE
           WHEN previous_week_start = DATE(week_start, '-7 days')
                AND bookings >= :min_bookings
                AND previous_bookings >= :min_bookings
           THEN cancellation_rate_pct - previous_rate_pct
       END AS change_pp
FROM previous_week
ORDER BY origin, destination, week_start;
