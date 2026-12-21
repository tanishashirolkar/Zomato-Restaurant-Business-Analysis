/* =========================================================
   PROJECT: ZOMATO BUSINESS ANALYSIS USING SQL

   Tool: MySQL Workbench
   Dataset: Zomato Bangalore Restaurant Dataset

   OBJECTIVE:
   To analyze restaurant data and identify useful
   business insights using SQL.

   BUSINESS AREAS:
   1. Restaurant distribution
   2. Location-wise performance
   3. Restaurant categories
   4. Ratings and customer votes
   5. Pricing and affordability
   6. Online ordering and table booking


   ========================================================= */
   
   -- =========================================================
-- MODULE 1: BUSINESS OVERVIEW
-- Step 1: Select the project database
-- =========================================================

USE zomato_analysis;

-- =========================================================
-- BUSINESS QUESTION 1:
-- Find the total number of restaurants in Bangalore.
--
-- WHY ARE WE DOING THIS?
-- To understand the size of the restaurant market
-- available in our dataset.
-- =========================================================

SELECT
    COUNT(*) AS total_restaurants
FROM restaurants;


-- =========================================================
-- BUSINESS QUESTION 2:
-- Find the top 10 locations having the highest
-- number of restaurants.
--
-- BUSINESS PURPOSE:
-- Identify areas with a high concentration
-- of restaurants.
--
-- SQL CONCEPTS:
-- JOIN, GROUP BY, COUNT, ORDER BY, LIMIT
-- =========================================================

SELECT
    l.location_name,
    COUNT(r.restaurant_id) AS total_restaurants

FROM restaurants r

INNER JOIN locations l
    ON r.location_id = l.location_id

GROUP BY
    l.location_name

ORDER BY
    total_restaurants DESC

LIMIT 10;

-- =====================================================
-- BUSINESS QUESTION 3:
-- Analyze average restaurant ratings by location.
--
-- STEP 1: Check the ratings table structure.
-- =====================================================

DESCRIBE restaurant_ratings;

-- =========================================================
-- BUSINESS QUESTION 3:
-- Which locations have the highest average restaurant ratings?
--
-- BUSINESS OBJECTIVE:
-- Identify locations where restaurants receive better
-- average customer ratings.
--
-- TABLES USED:
-- 1. restaurants
-- 2. locations
-- 3. restaurant_ratings
--
-- SQL CONCEPTS:
-- INNER JOIN, AVG(), COUNT(), GROUP BY,
-- HAVING, ORDER BY, LIMIT
-- =========================================================

SELECT
    l.location_name,
    ROUND(AVG(rr.rating), 2) AS average_rating,
    COUNT(rr.rating) AS total_rated_restaurants

FROM restaurants r

INNER JOIN locations l
    ON r.location_id = l.location_id

INNER JOIN restaurant_ratings rr
    ON r.restaurant_id = rr.restaurant_id

WHERE rr.rating IS NOT NULL

GROUP BY
    l.location_name

HAVING COUNT(rr.rating) >= 10

ORDER BY
    average_rating DESC

LIMIT 10;

-- Check total records in ratings table

SELECT
    COUNT(*) AS total_records,
    COUNT(rating) AS non_null_ratings,
    COUNT(DISTINCT restaurant_id) AS unique_restaurants
FROM restaurant_ratings;


-- Check matching restaurant IDs between both tables

SELECT
    COUNT(*) AS matched_records
FROM restaurants r

INNER JOIN restaurant_ratings rr
    ON r.restaurant_id = rr.restaurant_id;
    
    
-- Check average ratings by location without filtering

SELECT
    l.location_name,
    AVG(rr.rating) AS average_rating,
    COUNT(rr.rating) AS total_rated_restaurants

FROM restaurants r

INNER JOIN locations l
    ON r.location_id = l.location_id

INNER JOIN restaurant_ratings rr
    ON r.restaurant_id = rr.restaurant_id

GROUP BY l.location_name;  

-- =====================================================
-- DATA VALIDATION:
-- Check whether ratings exist in staging_zomato.
--
-- PURPOSE:
-- Verify that the original imported dataset contains
-- rating and vote information.
-- =====================================================

SELECT
    COUNT(*) AS total_records,
    COUNT(rate) AS available_ratings,
    COUNT(votes) AS available_votes

FROM staging_zomato;


-- Check sample ratings and votes

SELECT
    name,
    rate,
    votes

FROM staging_zomato

WHERE rate IS NOT NULL

LIMIT 20;


-- =====================================================
-- BUSINESS QUESTION 3:
-- STEP 1: Validate rating values.
--
-- PURPOSE:
-- Check different rating formats before inserting
-- them into the restaurant_ratings table.
-- =====================================================

SELECT
    rate,
    COUNT(*) AS total_records

FROM staging_zomato

GROUP BY rate

ORDER BY total_records DESC

LIMIT 30;

-- =====================================================
-- STEP 2: Check restaurant matching.
--
-- PURPOSE:
-- Find how many staging records match our
-- restaurants table.
-- =====================================================

SELECT
    COUNT(*) AS matched_records,
    COUNT(DISTINCT r.restaurant_id) AS matched_restaurants

FROM staging_zomato s

INNER JOIN restaurants r
    ON TRIM(s.name) = TRIM(r.restaurant_name)
    AND TRIM(s.address) = TRIM(r.address);
    
    
-- =====================================================
-- BUSINESS QUESTION 3:
-- STEP 3: Validate restaurant matching using location.
--
-- PURPOSE:
-- Match restaurants using:
-- 1. Restaurant name
-- 2. Restaurant address
-- 3. Location
--
-- This helps avoid incorrect duplicate matches.
-- =====================================================

SELECT
    COUNT(*) AS matched_records,
    COUNT(DISTINCT r.restaurant_id) AS matched_restaurants

FROM staging_zomato s

INNER JOIN locations l
    ON TRIM(s.location) = TRIM(l.location_name)

INNER JOIN restaurants r
    ON TRIM(s.name) = TRIM(r.restaurant_name)
    AND TRIM(s.address) = TRIM(r.address)
    AND r.location_id = l.location_id;
    
    
-- =====================================================
-- STEP 4: Calculate valid and missing ratings.
-- =====================================================

SELECT
    COUNT(*) AS total_records,

    SUM(
        CASE
            WHEN TRIM(rate) = '' OR rate IS NULL
            THEN 1 ELSE 0
        END
    ) AS missing_ratings,

    SUM(
        CASE
            WHEN TRIM(rate) <> ''
            AND rate IS NOT NULL
            THEN 1 ELSE 0
        END
    ) AS available_ratings

FROM staging_zomato;


-- =====================================================
-- BUSINESS QUESTION 3:
-- STEP 5: Check duplicate restaurant ratings.
--
-- PURPOSE:
-- Identify restaurants having multiple different
-- ratings or vote values in the staging dataset.
--
-- WHY?
-- We must avoid inserting conflicting records
-- into our restaurant_ratings table.
-- =====================================================

SELECT
    r.restaurant_id,
    r.restaurant_name,

    COUNT(*) AS source_records,

    COUNT(
        DISTINCT NULLIF(TRIM(s.rate), '')
    ) AS different_ratings,

    COUNT(
        DISTINCT NULLIF(TRIM(s.votes), '')
    ) AS different_vote_values

FROM staging_zomato s

INNER JOIN locations l
    ON TRIM(s.location) = TRIM(l.location_name)

INNER JOIN restaurants r
    ON TRIM(s.name) = TRIM(r.restaurant_name)
    AND TRIM(s.address) = TRIM(r.address)
    AND r.location_id = l.location_id

WHERE TRIM(s.rate) <> ''

GROUP BY
    r.restaurant_id,
    r.restaurant_name

HAVING
    different_ratings > 1
    OR different_vote_values > 1

LIMIT 20;

-- =====================================================
-- BUSINESS QUESTION 3:
-- STEP 6: Validate numeric rating values.
--
-- PURPOSE:
-- Identify ratings that cannot safely be converted
-- into decimal numbers.
-- =====================================================

SELECT
    rate,
    COUNT(*) AS total_records

FROM staging_zomato

WHERE TRIM(rate) <> ''
AND TRIM(rate) NOT REGEXP '^[0-5](\\.[0-9]+)?$'

GROUP BY rate;


-- =====================================================
-- BUSINESS QUESTION 3:
-- STEP 7: Populate restaurant_ratings table.
--
-- PURPOSE:
-- Transfer rating and vote information from staging
-- into our structured restaurant_ratings table.
--
-- DUPLICATE HANDLING:
-- AVG(rating) = Average of available ratings.
-- MAX(votes)  = Highest observed vote count.
--
-- ONE ROW PER RESTAURANT.
-- =====================================================

INSERT INTO restaurant_ratings
(
    restaurant_id,
    rating,
    votes
)

SELECT
    r.restaurant_id,

    ROUND(
        AVG(CAST(TRIM(s.rate) AS DECIMAL(3,1))),
        1
    ) AS rating,

    MAX(
        CASE
            WHEN TRIM(s.votes) REGEXP '^[0-9]+$'
            THEN CAST(TRIM(s.votes) AS UNSIGNED)
            ELSE 0
        END
    ) AS votes

FROM staging_zomato s

INNER JOIN locations l
    ON TRIM(s.location) = TRIM(l.location_name)

INNER JOIN restaurants r
    ON TRIM(s.name) = TRIM(r.restaurant_name)
    AND TRIM(s.address) = TRIM(r.address)
    AND r.location_id = l.location_id

WHERE TRIM(s.rate) REGEXP '^[0-5](\\.[0-9]+)?$'

GROUP BY r.restaurant_id;


-- =====================================================
-- STEP 8: Verify restaurant ratings table.
-- =====================================================

SELECT
    COUNT(*) AS total_rating_records,
    COUNT(rating) AS available_ratings,
    AVG(rating) AS overall_average_rating

FROM restaurant_ratings;

SELECT *
FROM restaurant_ratings
LIMIT 20;


-- =====================================================
-- ZOMATO SQL CASE STUDY
-- MODULE 1: RESTAURANT PERFORMANCE ANALYSIS
--
-- BUSINESS QUESTION 3:
-- Which locations have the highest average ratings?
--
-- TABLES USED:
-- 1. restaurants
-- 2. locations
-- 3. restaurant_ratings
--
-- CONCEPTS:
-- INNER JOIN, GROUP BY, AVG, COUNT,
-- HAVING, ORDER BY, LIMIT
-- =====================================================

SELECT
    l.location_name,

    ROUND(AVG(rr.rating), 2) AS average_rating,

    COUNT(rr.restaurant_id) AS total_rated_restaurants

FROM restaurants r

INNER JOIN locations l
    ON r.location_id = l.location_id

INNER JOIN restaurant_ratings rr
    ON r.restaurant_id = rr.restaurant_id

GROUP BY l.location_name

HAVING COUNT(rr.restaurant_id) >= 10

ORDER BY average_rating DESC

LIMIT 10;


-- =====================================================
-- BUSINESS QUESTION 4:
-- Which locations have the highest number
-- of restaurants?
-- =====================================================

SELECT
    l.location_name,
    COUNT(r.restaurant_id) AS total_restaurants

FROM restaurants r

INNER JOIN locations l
    ON r.location_id = l.location_id

GROUP BY l.location_name

ORDER BY total_restaurants DESC

LIMIT 10;


-- =====================================================
-- ZOMATO SQL CASE STUDY
-- MODULE 1: RESTAURANT PERFORMANCE ANALYSIS
--
-- BUSINESS QUESTION 5:
-- Which restaurant types are most common
-- in Bangalore?
--
-- TABLE USED:
-- restaurant_type_mapping
-- restaurant_types
-- =====================================================

SELECT
    rt.rest_type_name,

    COUNT(DISTINCT m.restaurant_id)
    AS total_restaurants

FROM restaurant_type_mapping m

INNER JOIN restaurant_types rt
    ON m.rest_type_id = rt.rest_type_id

GROUP BY rt.rest_type_name

ORDER BY total_restaurants DESC

LIMIT 10;


-- =====================================================
-- BUSINESS QUESTION 6:
-- Which restaurants have the highest customer ratings?
--
-- TABLES:
-- restaurants
-- restaurant_ratings
--
-- CONCEPTS:
-- INNER JOIN, WHERE, ORDER BY, LIMIT
-- =====================================================

SELECT
    r.restaurant_name,
    l.location_name,
    rr.rating,
    rr.votes

FROM restaurants r

INNER JOIN restaurant_ratings rr
    ON r.restaurant_id = rr.restaurant_id

INNER JOIN locations l
    ON r.location_id = l.location_id

WHERE rr.votes >= 100

ORDER BY rr.rating DESC, rr.votes DESC

LIMIT 10;


-- =====================================================
-- ZOMATO SQL CASE STUDY
-- MODULE 1: RESTAURANT PERFORMANCE ANALYSIS
--
-- BUSINESS QUESTION 7:
-- Which locations have the most highly rated restaurants?
--
-- CONDITION:
-- Rating >= 4.0
--
-- TABLES:
-- restaurants
-- locations
-- restaurant_ratings
-- =====================================================

SELECT
    l.location_name,

    COUNT(r.restaurant_id) AS highly_rated_restaurants,

    ROUND(AVG(rr.rating), 2) AS average_rating

FROM restaurants r

INNER JOIN locations l
    ON r.location_id = l.location_id

INNER JOIN restaurant_ratings rr
    ON r.restaurant_id = rr.restaurant_id

WHERE rr.rating >= 4.0

GROUP BY l.location_name

ORDER BY highly_rated_restaurants DESC

LIMIT 10;


-- =====================================================
-- ZOMATO SQL CASE STUDY
-- MODULE 1: RESTAURANT PERFORMANCE ANALYSIS
--
-- BUSINESS QUESTION 8:
-- Which restaurants have the highest customer votes?
--
-- TABLES:
-- restaurants
-- locations
-- restaurant_ratings
-- =====================================================

SELECT
    r.restaurant_name,
    l.location_name,
    rr.rating,
    rr.votes

FROM restaurants r

INNER JOIN locations l
    ON r.location_id = l.location_id

INNER JOIN restaurant_ratings rr
    ON r.restaurant_id = rr.restaurant_id

ORDER BY rr.votes DESC

LIMIT 10;


-- =====================================================
-- ZOMATO SQL CASE STUDY
-- MODULE 1: RESTAURANT PERFORMANCE ANALYSIS
--
-- BUSINESS QUESTION 9:
-- What is the distribution of restaurants
-- across different rating categories?
--
-- TABLE:
-- restaurant_ratings
-- =====================================================

SELECT

    CASE
        WHEN rating >= 4.0 THEN 'Highly Rated (4.0 - 5.0)'
        WHEN rating >= 3.0 THEN 'Average Rated (3.0 - 3.9)'
        WHEN rating >= 2.0 THEN 'Low Rated (2.0 - 2.9)'
        ELSE 'Very Low Rated (Below 2.0)'
    END AS rating_category,

    COUNT(*) AS total_restaurants

FROM restaurant_ratings

WHERE rating IS NOT NULL

GROUP BY rating_category

ORDER BY total_restaurants DESC;

-- =====================================================
-- ZOMATO SQL CASE STUDY
-- MODULE 1: RESTAURANT PERFORMANCE ANALYSIS
--
-- BUSINESS QUESTION 10:
-- Which locations have the highest number
-- of low-rated restaurants?
--
-- CONDITION:
-- Rating below 3.0
--
-- TABLES:
-- restaurants
-- locations
-- restaurant_ratings
-- =====================================================

SELECT
    l.location_name,

    COUNT(r.restaurant_id) AS low_rated_restaurants,

    ROUND(AVG(rr.rating), 2) AS average_rating

FROM restaurants r

INNER JOIN locations l
    ON r.location_id = l.location_id

INNER JOIN restaurant_ratings rr
    ON r.restaurant_id = rr.restaurant_id

WHERE rr.rating < 3.0

GROUP BY l.location_name

ORDER BY low_rated_restaurants DESC

LIMIT 10;