-- =====================================================
-- ZOMATO SQL CASE STUDY
-- MODULE 3: BUSINESS INSIGHTS & RECOMMENDATIONS
--
-- BUSINESS QUESTION 1:
-- Which locations need business improvement?
--
-- OBJECTIVE:
-- Identify locations with lower average ratings.
--
-- CONCEPTS:
-- INNER JOIN
-- GROUP BY
-- COUNT()
-- AVG()
-- ROUND()
-- CASE WHEN
-- ORDER BY
-- =====================================================

SELECT
    l.location_name,

    COUNT(DISTINCT r.restaurant_id) AS total_restaurants,

    ROUND(AVG(rr.rating), 2) AS average_rating,

    SUM(rr.votes) AS total_customer_votes,

    CASE
        WHEN AVG(rr.rating) >= 4.0 THEN 'Good Performance'
        WHEN AVG(rr.rating) >= 3.5 THEN 'Average Performance'
        ELSE 'Needs Improvement'
    END AS business_status

FROM restaurants r

INNER JOIN locations l
    ON r.location_id = l.location_id

INNER JOIN restaurant_ratings rr
    ON r.restaurant_id = rr.restaurant_id

WHERE rr.rating IS NOT NULL


GROUP BY l.location_name

HAVING COUNT(DISTINCT r.restaurant_id) >= 20

ORDER BY average_rating ASC;

-- =====================================================
-- ZOMATO SQL CASE STUDY
-- MODULE 3: BUSINESS INSIGHTS & RECOMMENDATIONS
--
-- BUSINESS QUESTION 2:
-- Which restaurant categories need improvement?
--
-- OBJECTIVE:
-- Compare customer ratings across restaurant categories.
-- =====================================================

SELECT
    rt.rest_type_name,

    COUNT(DISTINCT r.restaurant_id) AS total_restaurants,

    ROUND(AVG(rr.rating), 2) AS average_rating,

    SUM(rr.votes) AS total_customer_votes

FROM restaurants r

INNER JOIN restaurant_type_mapping m
    ON r.restaurant_id = m.restaurant_id

INNER JOIN restaurant_types rt
    ON m.rest_type_id = rt.rest_type_id

INNER JOIN restaurant_ratings rr
    ON r.restaurant_id = rr.restaurant_id

WHERE rr.rating IS NOT NULL

GROUP BY rt.rest_type_name

HAVING COUNT(DISTINCT r.restaurant_id) >= 20

ORDER BY average_rating ASC;


-- =====================================================
-- ZOMATO SQL CASE STUDY
-- MODULE 3: BUSINESS INSIGHTS & RECOMMENDATIONS
--
-- BUSINESS QUESTION 3:
-- Which restaurants have high ratings and votes?
--
-- OBJECTIVE:
-- Identify restaurants with ratings >= 4.0
-- and at least 500 customer votes.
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

WHERE rr.rating >= 4.0
AND rr.votes >= 500

ORDER BY rr.rating DESC, rr.votes DESC

LIMIT 20;


-- =====================================================
-- ZOMATO SQL CASE STUDY
-- MODULE 3: BUSINESS INSIGHTS & RECOMMENDATIONS
--
-- BUSINESS QUESTION 4:
-- Which restaurants need immediate attention?
--
-- CONDITIONS:
-- Rating below 3.0
-- Votes >= 100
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

WHERE rr.rating < 3.0
AND rr.votes >= 100

ORDER BY rr.rating ASC, rr.votes DESC

LIMIT 20;


-- =====================================================
-- ZOMATO SQL CASE STUDY
-- MODULE 3: BUSINESS INSIGHTS & RECOMMENDATIONS
--
-- BUSINESS QUESTION 5:
-- Overall restaurant performance by location
-- =====================================================

SELECT
    l.location_name,

    COUNT(DISTINCT r.restaurant_id) AS total_restaurants,

    ROUND(AVG(rr.rating), 2) AS average_rating,

    SUM(rr.votes) AS total_customer_votes,

    COUNT(DISTINCT CASE
        WHEN rr.rating >= 4.0 THEN r.restaurant_id
    END) AS highly_rated_restaurants,

    COUNT(DISTINCT CASE
        WHEN rr.rating < 3.0 THEN r.restaurant_id
    END) AS low_rated_restaurants

FROM restaurants r

INNER JOIN locations l
    ON r.location_id = l.location_id

INNER JOIN restaurant_ratings rr
    ON r.restaurant_id = rr.restaurant_id

GROUP BY l.location_name

HAVING COUNT(DISTINCT r.restaurant_id) >= 20

ORDER BY average_rating DESC

LIMIT 20;
