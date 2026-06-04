SELECT COUNT(*) AS "Total Completed Flights"
FROM vw_flights_clean;

SELECT ROUND(100.0 * SUM(cancelled) / COUNT(*), 2) AS "Cancellation Rate Percentage"
FROM flights;

SELECT ROUND(AVG(departure_delay), 2) AS "AVG Departure Delay Mins"
FROM vw_flights_clean;

SELECT a.airline_name AS "Airlines", ROUND(AVG(f.departure_delay), 2) AS "AVG Delay Mins"
FROM vw_flights_clean f
JOIN airlines a ON f.airline_code = a.airline_code
GROUP BY a.airline_name
ORDER BY AVG(f.departure_delay) DESC
LIMIT 10;

SELECT a.airline_name AS "Airlines", ROUND(AVG(f.departure_delay), 2) AS "AVG Delay Mins"
FROM vw_flights_clean f
JOIN airlines a ON f.airline_code = a.airline_code
GROUP BY a.airline_name
ORDER BY AVG(f.departure_delay) ASC
LIMIT 10;

-- Q6: Airports with Worst Delays (Bandara asal dengan delay terparah)
SELECT origin_airport AS "Airports Code IATA", ROUND(AVG(departure_delay), 2) AS "AVG Delay Mins"
FROM vw_flights_clean
GROUP BY origin_airport
ORDER BY AVG(departure_delay) DESC
LIMIT 10;

SELECT origin_airport AS "Airports Code IATA", ROUND(AVG(departure_delay), 2) AS "AVG Delay Mins"
FROM vw_flights_clean
GROUP BY origin_airport
ORDER BY AVG(departure_delay) ASC
LIMIT 10;

SELECT DATE_TRUNC('month', flight_date) AS "Flight Month", ROUND(AVG(arrival_delay), 2) AS "AVG Arrival Delay"
FROM vw_flights_clean
GROUP BY 1
ORDER BY 1;

SELECT EXTRACT(DOW FROM flight_date) AS "Day of Week", ROUND(AVG(arrival_delay), 2) AS "AVG Arrival Delay"
FROM vw_flights_clean
GROUP BY 1
ORDER BY 1;

SELECT 
    CASE 
        WHEN distance < 500 THEN '1. Short (< 500 miles)'
        WHEN distance < 1500 THEN '2. Medium (500 - 1500 miles)'
        ELSE '3. Long (> 1500 miles)'
    END AS "Flight Distance Category",
    ROUND(AVG(arrival_delay), 2) AS "AVG Arrival Delay"
FROM vw_flights_clean
GROUP BY 1
ORDER BY 1;

SELECT 
    airline_code,
    ROUND(AVG(arrival_delay), 2) AS "AVG Arrival Delay",
    RANK() OVER (ORDER BY AVG(arrival_delay) DESC) AS "Delay Rank"
FROM vw_flights_clean
GROUP BY airline_code;

SELECT 
    origin_airport,
    ROUND(AVG(departure_delay), 2) AS "AVG Departure Delay",
    DENSE_RANK() OVER (ORDER BY AVG(departure_delay) DESC) AS "Delay Dense Rank"
FROM vw_flights_clean
GROUP BY origin_airport
LIMIT 10;