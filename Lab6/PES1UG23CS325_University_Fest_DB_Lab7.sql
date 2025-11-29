-- =============================================
-- LAB 7: Nested, Correlated, Window & Full-Text Queries
-- Database: fest_database
-- =============================================

USE fest_database;

-- =============================================
-- Task 1: Nested Queries
-- =============================================

-- Q1: Participants who registered for events with price above average
SELECT DISTINCT p.name
FROM participant p
JOIN registration r ON p.SRN = r.SRN
JOIN event e ON r.event_id = e.event_id
WHERE e.price > (SELECT AVG(price) FROM event);

-- ------------------------------------------------

-- Q2: Events with more registrations than average number of registrations per event
SELECT e.event_name, COUNT(r.SRN) AS num_registrations
FROM event e
JOIN registration r ON e.event_id = r.event_id
GROUP BY e.event_id
HAVING COUNT(r.SRN) > (
    SELECT AVG(reg_count)
    FROM (
        SELECT COUNT(*) AS reg_count
        FROM registration
        GROUP BY event_id
    ) t
);

-- =============================================
-- Task 2: Correlated Queries
-- =============================================

-- Q3: Participants who registered for the highest-priced event(s)
SELECT DISTINCT p.name
FROM participant p
JOIN registration r ON p.SRN = r.SRN
JOIN event e ON r.event_id = e.event_id
WHERE e.price = (SELECT MAX(price) FROM event);

-- ------------------------------------------------

-- Q4: Stalls that offer items cheaper than the average price of that item across all stalls
SELECT DISTINCT s.name AS stall_name, si.item_name, si.price_per_unit
FROM stall s
JOIN stall_items si ON s.stall_id = si.stall_id
WHERE si.price_per_unit < (
    SELECT AVG(si2.price_per_unit)
    FROM stall_items si2
    WHERE si2.item_name = si.item_name
);

-- =============================================
-- Task 3: Window Functions
-- =============================================

-- Q5: Purchases per participant with rank based on total quantity bought
SELECT 
    p.SRN,
    p.name,
    COUNT(DISTINCT pu.timestamp) AS total_purchases,
    SUM(pu.quantity) AS total_quantity,
    RANK() OVER (ORDER BY SUM(pu.quantity) DESC) AS rank_by_quantity
FROM participant p
JOIN purchased pu ON p.SRN = pu.SRN
GROUP BY p.SRN, p.name;

-- ------------------------------------------------

-- Q6: Rank participants within their department by number of event registrations
SELECT 
    p.department,
    p.name,
    COUNT(r.event_id) AS total_number_of_events,
    RANK() OVER (PARTITION BY p.department ORDER BY COUNT(r.event_id) DESC) AS dept_rank
FROM participant p
JOIN registration r ON p.SRN = r.SRN
GROUP BY p.SRN, p.department, p.name;

-- =============================================
-- Task 4: Full Text Search
-- =============================================

-- NOTE: Ensure fulltext indexes exist before running Q7
-- Uncomment and run these once if needed:
-- ALTER TABLE event ADD FULLTEXT(event_name);
-- ALTER TABLE item ADD FULLTEXT(name);

-- Q7: Order events by relevance to the word "Tournament"
SELECT 
    event_name,
    MATCH(event_name) AGAINST('Tournament') AS relevance
FROM event
WHERE MATCH(event_name) AGAINST('Tournament')
ORDER BY relevance DESC;

-- ------------------------------------------------

-- Q8: List stalls offering items matching "chicken" or "soup" and total stock per stall
SELECT 
    s.name AS stall_name,
    SUM(si.total_quantity) AS total_stock
FROM stall s
JOIN stall_items si ON s.stall_id = si.stall_id
JOIN item i ON si.item_name = i.name
WHERE i.name LIKE '%chicken%' OR i.name LIKE '%soup%'
GROUP BY s.name;