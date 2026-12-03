WITH route_totals AS (
    SELECT
        f.origin,
        f.destination,
        COUNT(b.booking_id) AS bookings,
        SUM(CASE WHEN b.status = 'cancelled' THEN 1 ELSE 0 END) AS cancellations
    FROM flights AS f
    LEFT JOIN flight_instances AS i ON i.flight_id = f.flight_id
    LEFT JOIN bookings AS b ON b.instance_id = i.instance_id
    GROUP BY f.origin, f.destination
),
route_rates AS (
    SELECT *,
           1.0 * cancellations / NULLIF(bookings, 0) AS cancellation_rate
    FROM route_totals
    WHERE bookings >= :min_bookings
)
SELECT *,
       DENSE_RANK() OVER (
           PARTITION BY origin ORDER BY cancellation_rate DESC
       ) AS rank_at_origin
FROM route_rates
ORDER BY origin, rank_at_origin, destination;
