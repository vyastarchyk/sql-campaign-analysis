-- =====================================================
-- PROJECT 2: SQL Campaign Analysis
-- Database: campaign_analysis
-- Author: [Your Name]
-- =====================================================

-- Q1: Basic JOIN – Get click data with user info
-- =====================================================
SELECT 
    c.click_id,
    u.email,
    u.region,
    u.plan_type,
    camp.campaign_name,
    c.click_date,
    c.converted
FROM clicks c
JOIN users u ON c.user_id = u.user_id
JOIN campaigns camp ON c.campaign_id = camp.campaign_id
LIMIT 10;

-- =====================================================
-- Q2: Conversion Rate by Campaign
-- =====================================================
SELECT 
    camp.campaign_name,
    COUNT(c.click_id) AS total_clicks,
    SUM(c.converted) AS conversions,
    ROUND(100.0 * SUM(c.converted) / COUNT(c.click_id), 2) AS conversion_rate_pct
FROM clicks c
JOIN campaigns camp ON c.campaign_id = camp.campaign_id
GROUP BY camp.campaign_name
ORDER BY conversion_rate_pct DESC;

-- =====================================================
-- Q3: Conversion Rate by Region
-- =====================================================
SELECT 
    u.region,
    COUNT(c.click_id) AS total_clicks,
    SUM(c.converted) AS conversions,
    ROUND(100.0 * SUM(c.converted) / COUNT(c.click_id), 2) AS conversion_rate_pct
FROM clicks c
JOIN users u ON c.user_id = u.user_id
GROUP BY u.region
ORDER BY conversion_rate_pct DESC;

-- =====================================================
-- Q4: Conversion Rate by Plan Type
-- =====================================================
SELECT 
    u.plan_type,
    COUNT(c.click_id) AS total_clicks,
    SUM(c.converted) AS conversions,
    ROUND(100.0 * SUM(c.converted) / COUNT(c.click_id), 2) AS conversion_rate_pct
FROM clicks c
JOIN users u ON c.user_id = u.user_id
GROUP BY u.plan_type
ORDER BY conversion_rate_pct DESC;

-- =====================================================
-- Q5: Rank Campaigns by Performance (Window Function)
-- =====================================================
SELECT 
    camp.campaign_name,
    MAX(camp.offer_type) AS offer_type,
    MAX(camp.offer_value) AS offer_value,
    COUNT(c.click_id) AS total_clicks,
    SUM(c.converted) AS conversions,
    ROUND(100.0 * SUM(c.converted) / COUNT(c.click_id), 2) AS conversion_rate_pct,
    RANK() OVER (ORDER BY (SUM(c.converted) * 1.0 / COUNT(c.click_id)) DESC) AS performance_rank
FROM clicks c
JOIN campaigns camp ON c.campaign_id = camp.campaign_id
GROUP BY camp.campaign_name
ORDER BY performance_rank;

-- =====================================================
-- Q6: Data Quality Check – Users with No Clicks
-- =====================================================
SELECT 
    u.user_id,
    u.email,
    u.region,
    u.plan_type
FROM users u
LEFT JOIN clicks c ON u.user_id = c.user_id
WHERE c.click_id IS NULL;

-- =====================================================
-- Q7: Monthly Conversion Trends
-- =====================================================
SELECT 
    DATE_FORMAT(c.click_date, '%Y-%m') AS month,
    COUNT(c.click_id) AS total_clicks,
    SUM(c.converted) AS conversions,
    ROUND(100.0 * SUM(c.converted) / COUNT(c.click_id), 2) AS conversion_rate_pct
FROM clicks c
GROUP BY month
ORDER BY month;