-- ==============================
-- Airbnb Market Intelligence
-- Analytical SQL Layer (DuckDB)
-- London + New York Analysis
-- ==============================

-- 1. CITY LEVEL KPI SUMMARY
-- Business: overall market size comparison
SELECT
    city,
    COUNT(*) AS total_listings,
    ROUND(AVG(price), 2) AS avg_price,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(occupancy_rate), 3) AS avg_occupancy
FROM fact_listings
GROUP BY city
ORDER BY total_revenue DESC;


-- 2. TOP NEIGHBORHOODS BY REVENUE
-- Business: identify high-value investment zones
SELECT
    n.city,
    n.neighborhood,
    COUNT(f.listing_id) AS listings,
    ROUND(AVG(f.price), 2) AS avg_price,
    ROUND(SUM(f.revenue), 2) AS total_revenue
FROM fact_listings f
JOIN dim_neighborhood n
    ON f.neighborhood_id = n.neighborhood_id
GROUP BY n.city, n.neighborhood
ORDER BY total_revenue DESC
LIMIT 10;


-- 3. ROOM TYPE REVENUE ANALYSIS
-- Business: pricing strategy segmentation
SELECT
    room_type,
    COUNT(*) AS listings,
    ROUND(AVG(price), 2) AS avg_price,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM fact_listings
GROUP BY room_type
ORDER BY total_revenue DESC;


-- 4. SUPERHOST PERFORMANCE COMPARISON
-- Business: evaluate host quality impact
SELECT
    h.is_superhost,
    COUNT(f.listing_id) AS listings,
    ROUND(AVG(f.price), 2) AS avg_price,
    ROUND(AVG(f.review_score), 2) AS avg_rating,
    ROUND(SUM(f.revenue), 2) AS total_revenue
FROM fact_listings f
JOIN dim_host h
    ON f.host_id = h.host_id
GROUP BY h.is_superhost;


-- 5. OCCUPANCY BUCKET ANALYSIS
-- Business: demand segmentation
SELECT
    CASE
        WHEN occupancy_rate < 0.2 THEN 'Low (0-20%)'
        WHEN occupancy_rate < 0.5 THEN 'Medium (20-50%)'
        WHEN occupancy_rate < 0.8 THEN 'High (50-80%)'
        ELSE 'Very High (80%+)'
    END AS occupancy_segment,
    COUNT(*) AS listings,
    ROUND(AVG(price), 2) AS avg_price,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM fact_listings
GROUP BY occupancy_segment
ORDER BY total_revenue DESC;


-- 6. LONDON VS NEW YORK COMPARISON
-- Business: cross-market insight
SELECT
    city,
    ROUND(AVG(price), 2) AS avg_price,
    ROUND(AVG(occupancy_rate), 3) AS avg_occupancy,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM fact_listings
GROUP BY city;
