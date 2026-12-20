
-- ==========================================
-- ZOMATO SQL CASE STUDY
-- SCRIPT 01: DATABASE CREATION
-- ==========================================

-- Create database
CREATE DATABASE zomato_analysis;

-- Select database
USE zomato_analysis;

-- Display available databases
SHOW DATABASES;

-- Confirm selected database
SELECT DATABASE();


SHOW TABLES;



-- ==========================================
-- ZOMATO SQL CASE STUDY
-- SCRIPT 02: CREATE RESTAURANTS TABLE
-- ==========================================

USE zomato_analysis;

CREATE TABLE restaurants (

    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,

    restaurant_name VARCHAR(255) NOT NULL,

    url TEXT,

    address TEXT,

    location_id INT,

    rest_type_id INT

);

-- Display table structure
DESCRIBE restaurants;




-- =====================================
-- SCRIPT 02: CREATE LOCATIONS TABLE
-- =====================================

USE zomato_analysis;

CREATE TABLE locations (

    location_id INT AUTO_INCREMENT PRIMARY KEY,

    location_name VARCHAR(100) NOT NULL UNIQUE

);

-- Check table structure
DESCRIBE locations;



-- =====================================
-- SCRIPT 03: CREATE RESTAURANT TYPES
-- =====================================

USE zomato_analysis;

CREATE TABLE restaurant_types (

    rest_type_id INT AUTO_INCREMENT PRIMARY KEY,

    rest_type_name VARCHAR(100) NOT NULL UNIQUE

);

-- Check table structure
DESCRIBE restaurant_types;



-- =====================================
-- SCRIPT 04: CREATE ONLINE ORDER TABLE
-- =====================================

USE zomato_analysis;

CREATE TABLE online_order_options (

    online_order_id INT AUTO_INCREMENT PRIMARY KEY,

    online_order_status VARCHAR(10) NOT NULL UNIQUE

);

-- Check table structure
DESCRIBE online_order_options;



-- =====================================
-- SCRIPT 05: CREATE TABLE BOOKING OPTIONS
-- =====================================

USE zomato_analysis;

CREATE TABLE table_booking_options (

    booking_id INT AUTO_INCREMENT PRIMARY KEY,

    booking_status VARCHAR(10) NOT NULL UNIQUE

);

-- Check table structure
DESCRIBE table_booking_options;


-- =====================================
-- SCRIPT 06: CREATE CUISINES TABLE
-- =====================================

USE zomato_analysis;

CREATE TABLE cuisines (

    cuisine_id INT AUTO_INCREMENT PRIMARY KEY,

    cuisine_name VARCHAR(100) NOT NULL UNIQUE

);

-- Check table structure
DESCRIBE cuisines;



-- ==========================================
-- SCRIPT 07: RESTAURANT CUISINES
-- Junction Table
-- ==========================================

USE zomato_analysis;

CREATE TABLE restaurant_cuisines (

    restaurant_id INT NOT NULL,

    cuisine_id INT NOT NULL,

    PRIMARY KEY (restaurant_id, cuisine_id),

    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id),

    FOREIGN KEY (cuisine_id)
    REFERENCES cuisines(cuisine_id)

);

-- Check table structure
DESCRIBE restaurant_cuisines;




-- =====================================
-- SCRIPT 08: CREATE RESTAURANT RATINGS
-- =====================================

USE zomato_analysis;

CREATE TABLE restaurant_ratings (

    restaurant_id INT PRIMARY KEY,

    rating DECIMAL(2,1),

    votes INT DEFAULT 0,

    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id)

);

-- Check table structure
DESCRIBE restaurant_ratings;



-- =====================================
-- SCRIPT 09: CREATE RESTAURANT COST
-- =====================================

USE zomato_analysis;

CREATE TABLE restaurant_cost (

    restaurant_id INT PRIMARY KEY,

    approx_cost_for_two DECIMAL(10,2),

    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id)

);

-- Check table structure
DESCRIBE restaurant_cost;



-- ==========================================
-- SCRIPT 10: RESTAURANT CONTACT DETAILS
-- ==========================================

USE zomato_analysis;

CREATE TABLE restaurant_details (

    restaurant_id INT PRIMARY KEY,

    url TEXT,

    address TEXT,

    phone VARCHAR(100),

    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id)

);

-- Check table structure
DESCRIBE restaurant_details;



-- ==========================================
-- SCRIPT 11: RESTAURANT TYPE MAPPING
-- ==========================================

USE zomato_analysis;

CREATE TABLE restaurant_type_mapping (

    restaurant_id INT NOT NULL,

    rest_type_id INT NOT NULL,

    PRIMARY KEY (restaurant_id, rest_type_id),

    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id),

    FOREIGN KEY (rest_type_id)
    REFERENCES restaurant_types(rest_type_id)

);

-- Check table structure
DESCRIBE restaurant_type_mapping;



-- ==========================================
-- SCRIPT 12: RESTAURANT BOOKING MAPPING
-- ==========================================

USE zomato_analysis;

CREATE TABLE restaurant_booking (

    restaurant_id INT PRIMARY KEY,

    booking_id INT,

    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id),

    FOREIGN KEY (booking_id)
    REFERENCES table_booking_options(booking_id)

);

-- Check table structure
DESCRIBE restaurant_booking;



-- ==========================================
-- SCRIPT 13: RESTAURANT ONLINE ORDER MAPPING
-- ==========================================

USE zomato_analysis;

CREATE TABLE restaurant_online_order (

    restaurant_id INT PRIMARY KEY,

    online_order_id INT,

    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id),

    FOREIGN KEY (online_order_id)
    REFERENCES online_order_options(online_order_id)

);

-- Check table structure
DESCRIBE restaurant_online_order;


-- Verify all 13 tables
USE zomato_analysis;

SHOW TABLES;

-- Then check the relationships:
SHOW CREATE TABLE restaurant_online_order;




-- ==========================================
-- STEP 1: CREATE STAGING TABLE
-- ==========================================

USE zomato_analysis;

CREATE TABLE staging_zomato (

    url TEXT,
    address TEXT,
    name VARCHAR(255),
    online_order VARCHAR(10),
    book_table VARCHAR(10),
    rate VARCHAR(20),
    votes VARCHAR(20),
    phone VARCHAR(255),
    location VARCHAR(150),
    rest_type VARCHAR(255),
    dish_liked TEXT,
    cuisines TEXT,
    approx_cost_for_two VARCHAR(30),
    reviews_list LONGTEXT,
    menu_item LONGTEXT,
    listed_in_type VARCHAR(100),
    listed_in_city VARCHAR(150)

);

-- Check table structure
DESCRIBE staging_zomato;


-- CSV was not able it was showing error so to import through import wirzd so we are fixing it 
-- Check whether local CSV import is enabled
SHOW GLOBAL VARIABLES LIKE 'local_infile';

-- Enable local CSV file import
SET GLOBAL local_infile = 1;
-- Verify the setting
SHOW GLOBAL VARIABLES LIKE 'local_infile';

-- Now we'll import the CSV directly using SQL.
USE zomato_analysis;
SELECT COUNT(*) AS existing_records
FROM staging_zomato;


-- ==========================================
-- STEP 10: IMPORT CLEANED ZOMATO CSV
-- ==========================================

LOAD DATA LOCAL INFILE
'C:/My Projects DA/Zomato_SQL_Case_Study/dataset/processed/zomato_cleaned.csv'

INTO TABLE staging_zomato

CHARACTER SET utf8mb4

FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'

LINES TERMINATED BY '\n'

IGNORE 1 LINES

(
    url,
    address,
    name,
    online_order,
    book_table,
    rate,
    votes,
    phone,
    location,
    rest_type,
    dish_liked,
    cuisines,
    approx_cost_for_two,
    reviews_list,
    menu_item,
    listed_in_type,
    listed_in_city
);

-- Verify the imported data

-- 1. Check total records
SELECT COUNT(*) AS total_records
FROM staging_zomato;

-- 2. Display first 10 restaurants
SELECT *
FROM staging_zomato
LIMIT 10;

-- 3. Check column count
SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'zomato_analysis'
AND TABLE_NAME = 'staging_zomato';

-- 4. Check missing values
SELECT
    COUNT(*) AS total_records,
    SUM(name IS NULL) AS missing_names,
    SUM(location IS NULL) AS missing_locations,
    SUM(rate IS NULL OR rate = '') AS missing_ratings,
    SUM(phone IS NULL OR phone = '') AS missing_phones
FROM staging_zomato;

-- Insert unique locations
INSERT INTO locations (location_name)
SELECT DISTINCT location
FROM staging_zomato
WHERE location IS NOT NULL
AND location <> '';

SELECT *
FROM locations
LIMIT 20;

SELECT COUNT(*) AS total_locations
FROM locations;

-- Insert unique restaurant types
INSERT INTO restaurant_types (rest_type_name)
SELECT DISTINCT rest_type
FROM staging_zomato
WHERE rest_type IS NOT NULL
AND rest_type <> '';

-- Display restaurant types
SELECT *
FROM restaurant_types
LIMIT 20;
-- Count total restaurant types
SELECT COUNT(*) AS total_restaurant_types
FROM restaurant_types;

SELECT COUNT(*) AS total_restaurant_types
FROM restaurant_types;

SELECT DISTINCT rest_type
FROM staging_zomato
WHERE rest_type IS NOT NULL
ORDER BY rest_type;


-- Split combined restaurant types

WITH RECURSIVE split_types AS
(
    SELECT
        TRIM(SUBSTRING_INDEX(rest_type, ',', 1)) AS type_name,

        CASE
            WHEN rest_type LIKE '%,%'
            THEN SUBSTRING(rest_type, LOCATE(',', rest_type) + 1)
            ELSE ''
        END AS remaining

    FROM staging_zomato
    WHERE rest_type IS NOT NULL
    AND TRIM(rest_type) <> ''

    UNION ALL

    SELECT
        TRIM(SUBSTRING_INDEX(remaining, ',', 1)),

        CASE
            WHEN remaining LIKE '%,%'
            THEN SUBSTRING(remaining, LOCATE(',', remaining) + 1)
            ELSE ''
        END

    FROM split_types
    WHERE remaining <> ''
)

SELECT DISTINCT type_name
FROM split_types
WHERE type_name <> ''
ORDER BY type_name;

SELECT COUNT(*) AS total_mappings
FROM restaurant_type_mapping;

DELETE FROM restaurant_types
WHERE rest_type_id > 0;

SELECT COUNT(*) AS total_types
FROM restaurant_types;


USE zomato_analysis;
INSERT INTO restaurant_types (rest_type_name)

WITH RECURSIVE split_types AS
(
    SELECT
        TRIM(SUBSTRING_INDEX(rest_type, ',', 1)) AS type_name,

        CASE
            WHEN rest_type LIKE '%,%'
            THEN SUBSTRING(rest_type, LOCATE(',', rest_type) + 1)
            ELSE ''
        END AS remaining

    FROM staging_zomato
    WHERE rest_type IS NOT NULL
    AND TRIM(rest_type) <> ''

    UNION ALL

    SELECT
        TRIM(SUBSTRING_INDEX(remaining, ',', 1)),

        CASE
            WHEN remaining LIKE '%,%'
            THEN SUBSTRING(remaining, LOCATE(',', remaining) + 1)
            ELSE ''
        END

    FROM split_types
    WHERE remaining <> ''
)

SELECT DISTINCT type_name
FROM split_types
WHERE type_name <> '';


SELECT * FROM restaurant_types
ORDER BY rest_type_name;

SELECT COUNT(*) AS total_types
FROM restaurant_types;


SELECT COUNT(*) AS total_mappings
FROM restaurant_type_mapping;



INSERT INTO restaurant_type_mapping
(
    restaurant_id,
    rest_type_id
)

WITH RECURSIVE split_types AS
(
    SELECT
        restaurant_id,
        TRIM(SUBSTRING_INDEX(rest_type, ',', 1)) AS type_name,

        CASE
            WHEN rest_type LIKE '%,%'
            THEN SUBSTRING(rest_type, LOCATE(',', rest_type) + 1)
            ELSE ''
        END AS remaining

    FROM staging_zomato
    WHERE rest_type IS NOT NULL
    AND TRIM(rest_type) <> ''

    UNION ALL

    SELECT
        restaurant_id,
        TRIM(SUBSTRING_INDEX(remaining, ',', 1)),

        CASE
            WHEN remaining LIKE '%,%'
            THEN SUBSTRING(remaining, LOCATE(',', remaining) + 1)
            ELSE ''
        END

    FROM split_types
    WHERE remaining <> ''
)

SELECT DISTINCT
    s.restaurant_id,
    rt.rest_type_id

FROM split_types s

JOIN restaurants r
    ON s.restaurant_id = r.restaurant_id

JOIN restaurant_types rt
    ON s.type_name = rt.rest_type_name;
    
    
DESCRIBE staging_zomato;
DESCRIBE restaurants;

-- Check duplicate names in staging
SELECT
    name,
    COUNT(*) AS total
FROM staging_zomato
GROUP BY name
HAVING COUNT(*) > 1
ORDER BY total DESC
LIMIT 20;

-- Check duplicate names in restaurants
SELECT
    restaurant_name,
    COUNT(*) AS total
FROM restaurants
GROUP BY restaurant_name
HAVING COUNT(*) > 1
ORDER BY total DESC
LIMIT 20;

-- Check table record counts
SELECT COUNT(*) AS staging_records
FROM staging_zomato;

SELECT COUNT(*) AS restaurant_records
FROM restaurants;

-- Identify unique restaurant outlets
SELECT
    COUNT(*) AS unique_restaurants
FROM
(
    SELECT DISTINCT
        name,
        address,
        location
    FROM staging_zomato
) AS unique_outlets;

-- Check whether location names match
SELECT DISTINCT
    s.location
FROM staging_zomato s
LEFT JOIN locations l
    ON TRIM(s.location) = TRIM(l.location_name)
WHERE l.location_id IS NULL
  AND s.location IS NOT NULL;
  
  
  -- Insert restaurants into the restaurants table
SELECT COUNT(*) AS existing_restaurants
FROM restaurants;


-- Insert unique restaurant outlets

INSERT INTO restaurants
(
    restaurant_name,
    url,
    address,
    location_id
)

SELECT
    s.name,
    MIN(s.url),
    s.address,
    l.location_id

FROM staging_zomato s

JOIN locations l
    ON TRIM(s.location) = TRIM(l.location_name)

GROUP BY
    s.name,
    s.address,
    l.location_id;

-- Verify the insertion
SELECT COUNT(*) AS total_restaurants
FROM restaurants;

-- 
SELECT *
FROM restaurants
LIMIT 10;


SELECT
    COUNT(*) AS total_unique,
    SUM(name IS NULL OR TRIM(name) = '') AS missing_names,
    SUM(address IS NULL OR TRIM(address) = '') AS missing_addresses
FROM
(
    SELECT DISTINCT name, address, location
    FROM staging_zomato
) AS outlets;



SELECT COUNT(*) AS missing_location_matches
FROM staging_zomato s
LEFT JOIN locations l
    ON TRIM(s.location) = TRIM(l.location_name)
WHERE l.location_id IS NULL;

-- Find restaurants with missing locations
SELECT
    COUNT(*) AS missing_location_rows
FROM staging_zomato
WHERE location IS NULL
   OR TRIM(location) = '';
   
SELECT
    name,
    address,
    COUNT(*) AS records
FROM staging_zomato
WHERE location IS NULL
   OR TRIM(location) = ''
GROUP BY name, address;


-- Insert restaurants with missing locations

INSERT INTO restaurants
(
    restaurant_name,
    url,
    address,
    location_id
)

SELECT
    x.name,
    x.url,
    x.address,
    NULL

FROM
(
    SELECT
        name,
        MIN(url) AS url,
        address
    FROM staging_zomato
    WHERE location IS NULL
       OR TRIM(location) = ''
    GROUP BY name, address
) AS x

LEFT JOIN restaurants r
    ON r.restaurant_name = x.name
   AND r.address = x.address

WHERE r.restaurant_id IS NULL;

-- Verify the final restaurant count
SELECT COUNT(*) AS total_restaurants
FROM restaurants;


SELECT
    x.name,
    x.address,
    x.location
FROM
(
    SELECT DISTINCT
        name,
        address,
        location
    FROM staging_zomato
    WHERE location IS NULL
       OR TRIM(location) = ''
) x
JOIN restaurants r
    ON r.restaurant_name = x.name
   AND r.address = x.address;


SELECT COUNT(*) AS actual_unique_outlets
FROM
(
    SELECT DISTINCT
        name,
        address
    FROM staging_zomato
) AS unique_outlets;


-- Find duplicate restaurant outlets
SELECT
    restaurant_name,
    address,
    COUNT(*) AS total_records
FROM restaurants
GROUP BY
    restaurant_name,
    address
HAVING COUNT(*) > 1
ORDER BY total_records DESC;


-- Count how many extra records exist
SELECT
    COUNT(*) AS duplicate_groups,
    SUM(total_records - 1) AS extra_records
FROM
(
    SELECT COUNT(*) AS total_records
    FROM restaurants
    GROUP BY restaurant_name, address
    HAVING COUNT(*) > 1
) AS duplicates;


-- Inspect the duplicate records
SELECT
    r.restaurant_id,
    r.restaurant_name,
    r.address,
    r.location_id,
    l.location_name

FROM restaurants r

LEFT JOIN locations l
    ON r.location_id = l.location_id

JOIN
(
    SELECT
        restaurant_name,
        address
    FROM restaurants
    GROUP BY
        restaurant_name,
        address
    HAVING COUNT(*) > 1

) d

ON r.restaurant_name <=> d.restaurant_name
AND r.address <=> d.address

ORDER BY
    r.restaurant_name,
    r.restaurant_id

LIMIT 100;

-- Find actual duplicate records
SELECT
    restaurant_name,
    address,
    COUNT(*) AS total_records,
    COUNT(DISTINCT location_id) AS different_locations,
    GROUP_CONCAT(DISTINCT location_id) AS location_ids

FROM restaurants

GROUP BY
    restaurant_name,
    address

HAVING COUNT(*) > 1

ORDER BY total_records DESC;

-- 


-- USE zomato_analysis;

SELECT COUNT(*) AS total_restaurants
FROM restaurants;

SELECT COUNT(*) AS total_locations
FROM locations;

SELECT COUNT(*) AS total_restaurant_types
FROM restaurant_types;


-- Check restaurant-category relationships

SELECT COUNT(*) AS total_mappings
FROM restaurant_type_mapping;

-- Check restaurants without a category

SELECT COUNT(*) AS restaurants_without_type
FROM restaurants
WHERE rest_type_id IS NULL;


-- Check restaurant types in staging table

SELECT
    name,
    rest_type
FROM staging_zomato
WHERE rest_type IS NOT NULL
  AND TRIM(rest_type) <> ''
LIMIT 10;


-- Check available restaurant types

SELECT *
FROM restaurant_types
ORDER BY rest_type_id;


SELECT
    name,
    rest_type
FROM staging_zomato
WHERE rest_type IS NOT NULL
  AND TRIM(rest_type) <> ''
LIMIT 10;


USE zomato_analysis;

WITH RECURSIVE split_types AS
(
    SELECT
        name,
        address,
        location,
        TRIM(SUBSTRING_INDEX(rest_type, ',', 1)) AS type_name,

        CASE
            WHEN rest_type LIKE '%,%'
            THEN SUBSTRING(rest_type, LOCATE(',', rest_type) + 1)
            ELSE NULL
        END AS remaining

    FROM staging_zomato

    WHERE rest_type IS NOT NULL
      AND TRIM(rest_type) <> ''

    UNION ALL

    SELECT
        name,
        address,
        location,

        TRIM(SUBSTRING_INDEX(remaining, ',', 1)),

        CASE
            WHEN remaining LIKE '%,%'
            THEN SUBSTRING(remaining, LOCATE(',', remaining) + 1)
            ELSE NULL
        END

    FROM split_types

    WHERE remaining IS NOT NULL
      AND remaining <> ''
)

SELECT DISTINCT
    r.restaurant_id,
    r.restaurant_name,
    rt.rest_type_id,
    rt.rest_type_name

FROM split_types s

JOIN locations l
    ON TRIM(s.location) = TRIM(l.location_name)

JOIN restaurants r
    ON r.restaurant_name = s.name
   AND r.address = s.address
   AND r.location_id = l.location_id

JOIN restaurant_types rt
    ON LOWER(TRIM(s.type_name)) =
       LOWER(TRIM(rt.rest_type_name))

LIMIT 20;

-- Insert restaurant-category relationships
INSERT IGNORE INTO restaurant_type_mapping
(
    restaurant_id,
    rest_type_id
)

WITH RECURSIVE split_types AS
(
    SELECT
        name,
        address,
        location,
        TRIM(SUBSTRING_INDEX(rest_type, ',', 1)) AS type_name,

        CASE
            WHEN rest_type LIKE '%,%'
            THEN SUBSTRING(
                rest_type,
                LOCATE(',', rest_type) + 1
            )
            ELSE NULL
        END AS remaining

    FROM staging_zomato

    WHERE rest_type IS NOT NULL
      AND TRIM(rest_type) <> ''

    UNION ALL

    SELECT
        name,
        address,
        location,

        TRIM(SUBSTRING_INDEX(remaining, ',', 1)),

        CASE
            WHEN remaining LIKE '%,%'
            THEN SUBSTRING(
                remaining,
                LOCATE(',', remaining) + 1
            )
            ELSE NULL
        END

    FROM split_types

    WHERE remaining IS NOT NULL
      AND remaining <> ''
)

SELECT DISTINCT
    r.restaurant_id,
    rt.rest_type_id

FROM split_types s

JOIN locations l
    ON TRIM(s.location) = TRIM(l.location_name)

JOIN restaurants r
    ON r.restaurant_name = s.name
   AND r.address = s.address
   AND r.location_id = l.location_id

JOIN restaurant_types rt
    ON LOWER(TRIM(s.type_name)) =
       LOWER(TRIM(rt.rest_type_name));
       
       
-- Verify the insertion
SELECT COUNT(*) AS total_mappings
FROM restaurant_type_mapping;

-- 
SELECT
    r.restaurant_name,
    rt.rest_type_name

FROM restaurant_type_mapping m

JOIN restaurants r
    ON m.restaurant_id = r.restaurant_id

JOIN restaurant_types rt
    ON m.rest_type_id = rt.rest_type_id

LIMIT 20;



-- Check restaurants with multiple categories

SELECT
    r.restaurant_name,
    COUNT(m.rest_type_id) AS total_categories

FROM restaurants r

JOIN restaurant_type_mapping m
    ON r.restaurant_id = m.restaurant_id

GROUP BY
    r.restaurant_id,
    r.restaurant_name

HAVING COUNT(m.rest_type_id) > 1

ORDER BY total_categories DESC

LIMIT 10;