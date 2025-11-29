-- Task-1
-- Q1
SELECT DISTINCT p.name FROM participant p
JOIN registration r ON p.SRN = r.SRN
JOIN event e ON r.event_id = e.event_id
WHERE e.price > (
SELECT AVG(price) FROM event
);

-- Q2
SELECT e.event_id, e.event_name, COUNT(r.SRN) AS registrations_count FROM event e
LEFT JOIN registration r ON e.event_id = r.event_id
GROUP BY e.event_id, e.event_name HAVING COUNT(r.SRN) > (
SELECT AVG(reg_count) FROM (
SELECT COUNT(r2.SRN) AS reg_count FROM event ev
LEFT JOIN registration r2 ON ev.event_id = r2.event_id GROUP BY ev.event_id
) AS sub
);

-- Task-2
-- Q3
SELECT DISTINCT p.SRN, p.name FROM participant p
JOIN registration r ON p.SRN = r.SRN
JOIN event e ON r.event_id = e.event_id 
WHERE e.price = (SELECT MAX(price) FROM event);

-- Q4
SELECT DISTINCT s.stall_id, s.name AS stall_name, si.item_name, si.price_per_unit FROM stall s
JOIN stall_items si ON s.stall_id = si.stall_id
WHERE si.price_per_unit < (
SELECT AVG(si2.price_per_unit)
FROM stall_items si2
WHERE si2.item_name = si.item_name
);

-- Task-3
-- Q5
SELECT t.SRN, t.name, t.total_quantity, t.purchase_transactions, RANK() OVER (ORDER BY t.purchase_transactions DESC) AS txn_rank FROM (
SELECT p.SRN, p.name, COALESCE(SUM(pr.quantity), 0) AS total_quantity, COUNT(pr.timestamp) AS purchase_transactions FROM participant p
LEFT JOIN purchased pr ON p.SRN = pr.SRN
GROUP BY p.SRN, p.name
) AS t
ORDER BY t.purchase_transactions DESC, t.total_quantity DESC;

-- Q6
SELECT p.department, p.name, COALESCE(COUNT(r.event_id),0) AS total_number_of_events, RANK() OVER (
PARTITION BY p.department
ORDER BY COALESCE(COUNT(r.event_id),0) DESC
) AS dept_rank
FROM participant p
LEFT JOIN registration r ON p.SRN = r.SRN
GROUP BY p.department, p.SRN, p.name
ORDER BY p.department, dept_rank;

-- Task-4
-- Q7
ALTER TABLE event ADD FULLTEXT(event_name, building);
SELECT event_id, event_name, building, price,
MATCH(event_name, building) AGAINST ('Tournament' IN NATURAL LANGUAGE MODE) AS relevance
FROM event
WHERE MATCH(event_name, building) AGAINST ('Tournament' IN NATURAL LANGUAGE MODE)
ORDER BY relevance DESC;

-- Q8
ALTER TABLE item  ADD FULLTEXT(`name`);
SELECT s.stall_id, s.name AS stall_name, SUM(si.total_quantity) AS total_stock FROM stall s
JOIN stall_items si ON s.stall_id = si.stall_id
JOIN item it ON si.item_name = it.name
WHERE MATCH(it.`name`) AGAINST ('+chicken +soup' IN BOOLEAN MODE) OR MATCH(it.`name`) AGAINST ('chicken soup' IN NATURAL LANGUAGE MODE)
GROUP BY s.stall_id, s.name
ORDER BY total_stock DESC;
