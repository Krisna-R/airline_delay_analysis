SELECT COUNT(*) AS "Total Flights" FROM flights;
SELECT COUNT(DISTINCT airline_code) AS "Total Airlines" FROM flights;
SELECT COUNT(DISTINCT origin_airport) AS "Total Airports" FROM flights;

SELECT COUNT(*) AS "Missing Departure Delay" FROM flights WHERE departure_delay IS NULL;
SELECT COUNT(*) AS "Missing Arrival Delay" FROM flights WHERE arrival_delay IS NULL;
SELECT COUNT(*) AS "Missing Airports" FROM flights WHERE origin_airport IS NULL;

SELECT f.airline_code, COUNT(*) 
FROM flights f
LEFT JOIN airlines a ON f.airline_code = a.airline_code
WHERE a.airline_code IS NULL
GROUP BY f.airline_code;

SELECT f.origin_airport, COUNT(*) 
FROM flights f
LEFT JOIN airports a ON f.origin_airport = a.airport_code
WHERE a.airport_code IS NULL
GROUP BY f.origin_airport;

SELECT * FROM flights WHERE departure_delay < -1440;

SELECT * FROM flights WHERE arrival_delay > 1440;

SELECT * FROM flights WHERE distance < 0;