CREATE TABLE airlines (
    airline_code VARCHAR(10) PRIMARY KEY,
    airline_name VARCHAR(100)
);

CREATE TABLE airports (
    airport_code VARCHAR(10) PRIMARY KEY,
    airport_name VARCHAR(200),
    city VARCHAR(100),
    state VARCHAR(50),
    country VARCHAR(50),
    latitude NUMERIC,
    longitude NUMERIC
);

COPY airlines
FROM 'D:\All About Works\My Project\Airline Delay Analysis\data\airlines.csv'
DELIMITER ','
CSV HEADER;

COPY airports
FROM 'D:\All About Works\My Project\Airline Delay Analysis\data\airports.csv'
DELIMITER ','
CSV HEADER;

CREATE TABLE flights (
    year INTEGER, month INTEGER, day INTEGER, day_of_week INTEGER,
    airline_code VARCHAR(10), flight_number VARCHAR(20), tail_number VARCHAR(20),
    origin_airport VARCHAR(10), destination_airport VARCHAR(10),
    scheduled_departure INTEGER, departure_time INTEGER, departure_delay NUMERIC,
    taxi_out NUMERIC, wheels_off INTEGER, scheduled_time NUMERIC, elapsed_time NUMERIC,
    air_time NUMERIC, distance NUMERIC, wheels_on INTEGER, taxi_in NUMERIC,
    scheduled_arrival INTEGER, arrival_time INTEGER, arrival_delay NUMERIC,
    diverted INTEGER, cancelled INTEGER, cancellation_reason VARCHAR(10),
    air_system_delay NUMERIC, security_delay NUMERIC, airline_delay NUMERIC,
    late_aircraft_delay NUMERIC, weather_delay NUMERIC
);

COPY flights
FROM 'D:\All About Works\My Project\Airline Delay Analysis\data\flights.csv'
DELIMITER ','
CSV HEADER;

INSERT INTO airports (airport_code, airport_name, city, state, country)
SELECT DISTINCT origin_airport, 'Unknown/Numeric Code', 'Unknown', 'NA', 'USA'
FROM flights
WHERE origin_airport NOT IN (SELECT airport_code FROM airports);

INSERT INTO airports (airport_code, airport_name, city, state, country)
SELECT DISTINCT destination_airport, 'Unknown/Numeric Code', 'Unknown', 'NA', 'USA'
FROM flights
WHERE destination_airport NOT IN (SELECT airport_code FROM airports);

INSERT INTO airlines (airline_code, airline_name)
SELECT DISTINCT airline_code, 'Unknown Airline'
FROM flights
WHERE airline_code NOT IN (SELECT airline_code FROM airlines);

ALTER TABLE flights
ADD CONSTRAINT fk_airline FOREIGN KEY (airline_code) REFERENCES airlines(airline_code),
ADD CONSTRAINT fk_origin_airport FOREIGN KEY (origin_airport) REFERENCES airports(airport_code),
ADD CONSTRAINT fk_dest_airport FOREIGN KEY (destination_airport) REFERENCES airports(airport_code);