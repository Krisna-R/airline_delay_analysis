EXPLAIN ANALYZE
SELECT 
    origin_airport,
    AVG(departure_delay)
FROM vw_flights_clean
GROUP BY origin_airport;
-- Execution Time: 1720.319 ms

CREATE INDEX idx_airline ON flights(airline_code);
CREATE INDEX idx_origin ON flights(origin_airport);
CREATE INDEX idx_date ON flights(year,month,day);

EXPLAIN ANALYZE
SELECT 
    origin_airport,
    AVG(departure_delay)
FROM vw_flights_clean
GROUP BY origin_airport;
-- Execution Time: 1629.943 ms