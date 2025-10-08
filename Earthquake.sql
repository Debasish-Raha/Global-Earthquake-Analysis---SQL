# Data Cleaning And Preprocessing

SELECT * FROM earthquake_analysis.significant_earthquakes;

ALTER TABLE significant_earthquakes
ADD COLUMN eq_date DATE,
ADD COLUMN eq_time TIME;

UPDATE significant_earthquakes
SET eq_date = DATE(time),
    eq_time = TIME(time);
    
DELETE FROM significant_earthquakes
WHERE mag IS NULL OR latitude IS NULL OR longitude IS NULL OR depth IS NULL;

UPDATE significant_earthquakes
SET place = CONCAT(UCASE(SUBSTRING(TRIM(place), 1, 1)), LCASE(SUBSTRING(TRIM(place), 2)));

UPDATE significant_earthquakes
SET place = CONCAT(UCASE(SUBSTRING(TRIM(place), 1, 1)), LCASE(SUBSTRING(TRIM(place), 2)));

SELECT * FROM significant_earthquakes
WHERE NOT (
    mag REGEXP '^[0-9.]+$' AND
    depth REGEXP '^[0-9.]+$' AND
    latitude REGEXP '^-?[0-9.]+$' AND
    longitude REGEXP '^-?[0-9.]+$'
);
