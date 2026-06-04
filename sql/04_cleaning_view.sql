CREATE OR REPLACE VIEW vw_flights_clean AS
SELECT 
    MAKE_DATE(year, month, day) AS flight_date,
    airline_code,
    flight_number,
    origin_airport,
    destination_airport,
    scheduled_departure,
    departure_time,
    departure_delay,
    arrival_time,
    arrival_delay,
    cancelled,
    diverted,
    air_time,
    distance
FROM flights
WHERE cancelled = 0 
AND arrival_delay < 1440 
AND arrival_delay IS NOT NULL 
AND departure_delay IS NOT NULL
AND origin_airport  IS NOT NULL;

SELECT * FROM vw_flights_clean