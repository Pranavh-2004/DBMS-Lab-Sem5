mysql> SHOW DATABASES;
+--------------------+
| Database           |
+--------------------+
| assignment_sept4   |
| college            |
| company            |
| Fest_Database      |
| fest_management    |
| information_schema |
| mysql              |
| performance_schema |
| sys                |
| university         |
+--------------------+
10 rows in set (0.001 sec)

mysql> USE Fest_Database;
Reading table information for completion of table and column names
You can turn off this feature to get a quicker startup with -A

Database changed
mysql> SHOW TABLES;
+-------------------------+
| Tables_in_fest_database |
+-------------------------+
| event                   |
| event_conduction        |
| fest                    |
| item                    |
| member                  |
| participant             |
| purchased               |
| registration            |
| stall                   |
| stall_items             |
| team                    |
| visitor                 |
+-------------------------+
12 rows in set (0.002 sec)

mysql> 

mysql> DESC purchased;
+-----------+-------------+------+-----+---------+-------+
| Field     | Type        | Null | Key | Default | Extra |
+-----------+-------------+------+-----+---------+-------+
| SRN       | varchar(10) | NO   | PRI | NULL    |       |
| stall_id  | varchar(5)  | NO   | PRI | NULL    |       |
| item_name | varchar(25) | NO   | PRI | NULL    |       |
| timestamp | timestamp   | NO   | PRI | NULL    |       |
| quantity  | int         | YES  |     | NULL    |       |
+-----------+-------------+------+-----+---------+-------+
5 rows in set (0.011 sec)

mysql> DESC stall_items;
+----------------+---------------+------+-----+---------+-------+
| Field          | Type          | Null | Key | Default | Extra |
+----------------+---------------+------+-----+---------+-------+
| stall_id       | varchar(5)    | NO   | PRI | NULL    |       |
| item_name      | varchar(25)   | NO   | PRI | NULL    |       |
| price_per_unit | decimal(10,2) | YES  |     | NULL    |       |
| total_quantity | int           | YES  |     | NULL    |       |
+----------------+---------------+------+-----+---------+-------+
4 rows in set (0.002 sec)

mysql> 

mysql> SELECT * FROM stall_items;
+----------+---------------------------+----------------+----------------+
| stall_id | item_name                 | price_per_unit | total_quantity |
+----------+---------------------------+----------------+----------------+
| S1       | Caprese Salad             |         249.00 |             35 |
| S1       | Classic Caesar Salad      |         349.50 |             45 |
| S1       | Margherita Pizza          |         350.00 |             25 |
| S1       | Mushroom Risotto          |         359.00 |             25 |
| S1       | Spinach and Feta Omelette |         259.00 |             40 |
| S1       | Vegetable Pad Thai        |         329.00 |             25 |
| S1       | Vegetable Stir-Fry        |         299.00 |             30 |
| S1       | Veggie Wrap               |         399.00 |             50 |
| S2       | Chicken Noodle Soup       |         529.00 |             30 |
| S2       | Fish Tacos                |         449.00 |             25 |
| S2       | Mushroom Risotto          |         387.00 |             28 |
| S2       | Vegetable Stir-Fry        |         322.00 |             28 |
| S2       | Veggie Wrap               |         429.00 |             40 |
| S3       | Chicken Noodle Soup       |         564.50 |             25 |
| S3       | Fish Tacos                |         481.50 |             23 |
| S3       | Mushroom Risotto          |         349.00 |             35 |
| S3       | Spinach and Feta Omelette |         282.50 |             38 |
| S3       | Vegetable Stir-Fry        |         293.00 |             35 |
| S3       | Veggie Wrap               |         379.00 |             55 |
| S4       | BBQ Chicken Sandwich      |         489.00 |             20 |
| S4       | Chicken Noodle Soup       |         519.75 |             35 |
| S4       | Fish Tacos                |         470.00 |             28 |
| S4       | Grilled Steak             |         573.75 |             17 |
| S4       | Shrimp Scampi             |         419.00 |             20 |
| S5       | Classic Caesar Salad      |         349.25 |             50 |
| S5       | Margherita Pizza          |         349.00 |             25 |
| S5       | Mushroom Risotto          |         360.00 |             38 |
| S5       | Vegetable Pad Thai        |         324.25 |             28 |
| S5       | Veggie Wrap               |         400.00 |             60 |
| S6       | Chicken Noodle Soup       |         550.00 |             28 |
| S6       | Fish Tacos                |         470.00 |             26 |
| S6       | Grilled Steak             |         622.50 |             14 |
| S6       | Shrimp Scampi             |         412.75 |             22 |
| S7       | BBQ Chicken Sandwich      |         510.00 |             16 |
| S7       | Classic Caesar Salad      |         382.50 |             38 |
| S7       | Fish Tacos                |         450.00 |             30 |
| S7       | Margherita Pizza          |         375.00 |             23 |
| S7       | Mushroom Risotto          |         378.50 |             32 |
| S7       | Mutton Stroganoff         |         594.50 |             18 |
| S7       | Vegetable Stir-Fry        |         318.50 |             32 |
| S7       | Veggie Wrap               |         412.50 |             45 |
| S8       | BBQ Chicken Sandwich      |         490.00 |             24 |
| S8       | Chicken Noodle Soup       |         525.00 |             32 |
| S8       | Fish Tacos                |         450.00 |             30 |
| S8       | Grilled Steak             |         589.00 |             15 |
| S8       | Shrimp Scampi             |         420.00 |             24 |
| S9       | Bacon-Wrapped Shrimp      |         589.00 |             15 |
| S9       | BBQ Chicken Sandwich      |         524.50 |             18 |
| S9       | Chicken Noodle Soup       |         590.00 |             32 |
| S9       | Classic Caesar Salad      |         360.00 |             48 |
| S9       | Fish Tacos                |         470.00 |             30 |
| S9       | Margherita Pizza          |         339.00 |             28 |
| S9       | Mushroom Risotto          |         378.50 |             40 |
| S9       | Mutton Stroganoff         |         559.00 |             20 |
| S9       | Spinach and Feta Omelette |         257.25 |             45 |
| S9       | Vegetable Pad Thai        |         340.00 |             32 |
| S9       | Vegetable Stir-Fry        |         300.00 |             38 |
+----------+---------------------------+----------------+----------------+
57 rows in set (0.035 sec)

mysql> 

mysql> SELECT * FROM stall_items WHERE stall_id = 'S1';
+----------+---------------------------+----------------+----------------+
| stall_id | item_name                 | price_per_unit | total_quantity |
+----------+---------------------------+----------------+----------------+
| S1       | Caprese Salad             |         249.00 |             35 |
| S1       | Classic Caesar Salad      |         349.50 |             45 |
| S1       | Margherita Pizza          |         350.00 |             25 |
| S1       | Mushroom Risotto          |         359.00 |             25 |
| S1       | Spinach and Feta Omelette |         259.00 |             40 |
| S1       | Vegetable Pad Thai        |         329.00 |             25 |
| S1       | Vegetable Stir-Fry        |         299.00 |             30 |
| S1       | Veggie Wrap               |         399.00 |             50 |
+----------+---------------------------+----------------+----------------+
8 rows in set (0.038 sec)

mysql> DELIMITER $$
mysql> CREATE TRIGGER DecreaseQuantityAfterPurchase
    -> AFTER INSERT ON purchased
    -> FOR EACH ROW
    -> BEGIN
    -> UPDATE stall_items
    -> SET total_quantity = total_quantity - NEW.quantity
    -> WHERE stall_id = NEW.stall_id AND item_name = NEW.item_name;
    -> END $$
Query OK, 0 rows affected (0.093 sec)

mysql> DELIMITER ;
mysql> 

mysql> INSERT INTO purchased (SRN, stall_id, item_name, timestamp, quantity)
    -> VALUES ('P1002', 'S1', 'Veggie Wrap', NOW(), 2);
Query OK, 1 row affected (0.064 sec)

mysql> 

mysql> SELECT * FROM stall_items WHERE stall_id = 'S1';
+----------+---------------------------+----------------+----------------+
| stall_id | item_name                 | price_per_unit | total_quantity |
+----------+---------------------------+----------------+----------------+
| S1       | Caprese Salad             |         249.00 |             35 |
| S1       | Classic Caesar Salad      |         349.50 |             45 |
| S1       | Margherita Pizza          |         350.00 |             25 |
| S1       | Mushroom Risotto          |         359.00 |             25 |
| S1       | Spinach and Feta Omelette |         259.00 |             40 |
| S1       | Vegetable Pad Thai        |         329.00 |             25 |
| S1       | Vegetable Stir-Fry        |         299.00 |             30 |
| S1       | Veggie Wrap               |         399.00 |             48 |
+----------+---------------------------+----------------+----------------+
8 rows in set (0.041 sec)

mysql> 

mysql> SELECT * FROM purchased;
+-------+----------+---------------------------+---------------------+----------+
| SRN   | stall_id | item_name                 | timestamp           | quantity |
+-------+----------+---------------------------+---------------------+----------+
| P1001 | S1       | Mushroom Risotto          | 2023-04-15 13:00:05 |        3 |
| P1001 | S1       | Veggie Wrap               | 2023-04-15 12:00:00 |        2 |
| P1001 | S5       | Classic Caesar Salad      | 2022-04-17 10:10:00 |        2 |
| P1001 | S5       | Veggie Wrap               | 2022-04-17 10:10:00 |        3 |
| P1002 | S1       | Caprese Salad             | 2023-04-16 13:33:00 |        3 |
| P1002 | S1       | Classic Caesar Salad      | 2023-04-16 13:33:00 |        3 |
| P1002 | S1       | Veggie Wrap               | 2025-10-03 20:24:29 |        2 |
| P1002 | S9       | Margherita Pizza          | 2023-04-16 12:30:00 |        1 |
| P1002 | S9       | Vegetable Stir-Fry        | 2023-04-16 17:19:00 |        5 |
| P1003 | S7       | Fish Tacos                | 2022-04-19 11:25:00 |        2 |
| P1003 | S7       | Veggie Wrap               | 2022-04-19 14:00:00 |        1 |
| P1003 | S8       | Fish Tacos                | 2022-04-19 12:25:00 |        1 |
| P1003 | S8       | Shrimp Scampi             | 2022-04-19 12:25:00 |        2 |
| P1004 | S7       | Margherita Pizza          | 2022-04-19 11:00:00 |        2 |
| P1004 | S7       | Veggie Wrap               | 2022-04-19 11:00:00 |        4 |
| P1005 | S2       | Fish Tacos                | 2023-04-16 10:30:00 |        4 |
| P1005 | S3       | Chicken Noodle Soup       | 2023-04-16 11:05:00 |        2 |
| P1005 | S3       | Fish Tacos                | 2023-04-16 12:15:00 |        5 |
| P1005 | S4       | BBQ Chicken Sandwich      | 2022-04-17 13:20:00 |        2 |
| P1005 | S4       | Chicken Noodle Soup       | 2022-04-17 13:20:00 |        1 |
| P1005 | S4       | Fish Tacos                | 2022-04-17 12:50:00 |        3 |
| P1005 | S4       | Grilled Steak             | 2022-04-17 14:30:00 |        2 |
| P1005 | S4       | Shrimp Scampi             | 2022-04-17 14:30:00 |        1 |
| P1005 | S9       | Mutton Stroganoff         | 2023-04-16 13:35:00 |        1 |
| P1006 | S1       | Margherita Pizza          | 2023-04-16 14:50:00 |        1 |
| P1006 | S2       | Fish Tacos                | 2023-04-16 15:55:00 |        1 |
| P1006 | S9       | Vegetable Stir-Fry        | 2023-04-16 10:45:00 |        2 |
| P1008 | S4       | BBQ Chicken Sandwich      | 2022-04-17 15:10:00 |        1 |
| P1008 | S5       | Mushroom Risotto          | 2022-04-17 15:00:00 |        3 |
| P1008 | S5       | Vegetable Pad Thai        | 2022-04-17 15:00:00 |        1 |
| P1008 | S6       | Fish Tacos                | 2022-04-17 10:45:00 |        3 |
| P1008 | S6       | Grilled Steak             | 2022-04-17 10:45:00 |        2 |
| P1010 | S4       | Chicken Noodle Soup       | 2022-04-17 13:05:00 |        3 |
| P1010 | S5       | Mushroom Risotto          | 2022-04-17 17:15:00 |        1 |
| P1010 | S6       | Shrimp Scampi             | 2022-04-17 17:20:00 |        2 |
| P1010 | S9       | Mutton Stroganoff         | 2023-04-16 13:10:00 |        1 |
| P1010 | S9       | Spinach and Feta Omelette | 2023-04-16 13:10:00 |        1 |
| P1017 | S1       | Classic Caesar Salad      | 2023-04-16 10:05:00 |        3 |
| P1017 | S1       | Spinach and Feta Omelette | 2023-04-16 10:05:00 |        2 |
| P1017 | S2       | Fish Tacos                | 2023-04-16 16:00:00 |        5 |
| P1017 | S3       | Chicken Noodle Soup       | 2023-04-16 12:25:00 |        3 |
| P1017 | S3       | Vegetable Stir-Fry        | 2023-04-16 12:25:00 |        4 |
| P1017 | S6       | Fish Tacos                | 2025-07-10 14:00:00 |        3 |
| P1017 | S9       | Bacon-Wrapped Shrimp      | 2023-04-16 17:30:00 |        2 |
| P1024 | S4       | Chicken Noodle Soup       | 2022-04-17 13:15:00 |        1 |
| P1024 | S5       | Vegetable Pad Thai        | 2022-04-17 15:00:00 |        2 |
| P1024 | S6       | Grilled Steak             | 2022-04-17 11:05:00 |        2 |
| P1024 | S6       | Shrimp Scampi             | 2022-04-17 11:05:00 |        3 |
+-------+----------+---------------------------+---------------------+----------+
48 rows in set (0.049 sec)

mysql> 

mysql> SELECT * FROM stall_items WHERE stall_id = 'S2';
+----------+---------------------+----------------+----------------+
| stall_id | item_name           | price_per_unit | total_quantity |
+----------+---------------------+----------------+----------------+
| S2       | Chicken Noodle Soup |         529.00 |             30 |
| S2       | Fish Tacos          |         449.00 |             25 |
| S2       | Mushroom Risotto    |         387.00 |             28 |
| S2       | Vegetable Stir-Fry  |         322.00 |             28 |
| S2       | Veggie Wrap         |         429.00 |             40 |
+----------+---------------------+----------------+----------------+
5 rows in set (0.069 sec)

mysql> 

mysql> DELIMITER $$
mysql> CREATE TRIGGER PreventExcessPurchase
    -> BEFORE INSERT ON purchased
    -> FOR EACH ROW
    -> BEGIN
    -> IF NEW.quantity > 5 THEN
    -> SIGNAL SQLSTATE '45000'
    -> SET MESSAGE_TEXT = 'You cannot purchase more than 5 units of a single item!';
    -> END IF;
    -> END $$
Query OK, 0 rows affected (0.105 sec)

mysql> DELIMITER ;
mysql> 

mysql> INSERT INTO purchased (SRN, stall_id, item_name, timestamp, quantity) 
    -> VALUES ('P1003', 'S2', 'Fish Tacos', NOW(), 6);
ERROR 1644 (45000): You cannot purchase more than 5 units of a single item!
mysql> 

mysql> SELECT * FROM stall_items WHERE stall_id = 'S2';
+----------+---------------------+----------------+----------------+
| stall_id | item_name           | price_per_unit | total_quantity |
+----------+---------------------+----------------+----------------+
| S2       | Chicken Noodle Soup |         529.00 |             30 |
| S2       | Fish Tacos          |         449.00 |             25 |
| S2       | Mushroom Risotto    |         387.00 |             28 |
| S2       | Vegetable Stir-Fry  |         322.00 |             28 |
| S2       | Veggie Wrap         |         429.00 |             40 |
+----------+---------------------+----------------+----------------+
5 rows in set (0.037 sec)

mysql> 

mysql> SELECT * FROM purchased WHERE stall_id = 'S1';
+-------+----------+---------------------------+---------------------+----------+
| SRN   | stall_id | item_name                 | timestamp           | quantity |
+-------+----------+---------------------------+---------------------+----------+
| P1001 | S1       | Mushroom Risotto          | 2023-04-15 13:00:05 |        3 |
| P1001 | S1       | Veggie Wrap               | 2023-04-15 12:00:00 |        2 |
| P1002 | S1       | Caprese Salad             | 2023-04-16 13:33:00 |        3 |
| P1002 | S1       | Classic Caesar Salad      | 2023-04-16 13:33:00 |        3 |
| P1002 | S1       | Veggie Wrap               | 2025-10-03 20:24:29 |        2 |
| P1006 | S1       | Margherita Pizza          | 2023-04-16 14:50:00 |        1 |
| P1017 | S1       | Classic Caesar Salad      | 2023-04-16 10:05:00 |        3 |
| P1017 | S1       | Spinach and Feta Omelette | 2023-04-16 10:05:00 |        2 |
+-------+----------+---------------------------+---------------------+----------+
8 rows in set (0.042 sec)

mysql> 

mysql> SELECT * FROM stall_items WHERE stall_id = 'S1';
+----------+---------------------------+----------------+----------------+
| stall_id | item_name                 | price_per_unit | total_quantity |
+----------+---------------------------+----------------+----------------+
| S1       | Caprese Salad             |         249.00 |             35 |
| S1       | Classic Caesar Salad      |         349.50 |             45 |
| S1       | Margherita Pizza          |         350.00 |             25 |
| S1       | Mushroom Risotto          |         359.00 |             25 |
| S1       | Spinach and Feta Omelette |         259.00 |             40 |
| S1       | Vegetable Pad Thai        |         329.00 |             25 |
| S1       | Vegetable Stir-Fry        |         299.00 |             30 |
| S1       | Veggie Wrap               |         399.00 |             48 |
+----------+---------------------------+----------------+----------------+
8 rows in set (0.057 sec)

mysql> 

mysql> DELIMITER $$
mysql> CREATE PROCEDURE GetStallSales(IN in_stall_id VARCHAR(5))
    -> BEGIN
    -> SELECT si.stall_id,
    -> SUM(si.price_per_unit * p.quantity) AS total_sales
    -> FROM purchased p
    -> JOIN stall_items si
    -> ON p.stall_id = si.stall_id AND p.item_name = si.item_name
    -> WHERE si.stall_id = in_stall_id
    -> GROUP BY si.stall_id;
    -> END $$
Query OK, 0 rows affected (0.111 sec)

mysql> DELIMITER ;
mysql> 

mysql> CALL GetStallSales('S1');
+----------+-------------+
| stall_id | total_sales |
+----------+-------------+
| S1       |     6385.00 |
+----------+-------------+
1 row in set (0.013 sec)

Query OK, 0 rows affected (0.014 sec)

mysql> 

mysql> SELECT * FROM registration WHERE registration_id = 'R200';
Empty set (0.041 sec)

mysql> 

mysql> DELIMITER $$
mysql> CREATE PROCEDURE RegisterParticipant(
    -> IN in_registration_id VARCHAR(5),
    -> IN in_event_id VARCHAR(5),
    -> IN in_SRN VARCHAR(10)
    -> )
    -> BEGIN
    -> INSERT INTO registration (registration_id, event_id, SRN)
    -> VALUES (in_registration_id, in_event_id, in_SRN);
    -> END $$
Query OK, 0 rows affected (0.054 sec)

mysql> DELIMITER ;
mysql> 

mysql> CALL RegisterParticipant('R200', 'E5', 'P1010');
Query OK, 1 row affected (0.039 sec)

mysql> 

mysql> SELECT * FROM registration WHERE registration_id = 'R200';
+----------+-------+-----------------+
| event_id | SRN   | registration_id |
+----------+-------+-----------------+
| E5       | P1010 | R200            |
+----------+-------+-----------------+
1 row in set (0.029 sec)

mysql> 

mysql> SELECT * FROM event WHERE event_id = 'E5';
+----------+------------+----------------+-------+---------+--------+---------+
| event_id | event_name | building       | floor | room_no | price  | team_id |
+----------+------------+----------------+-------+---------+--------+---------+
| E5       | Code Jam   | @Computer%Lab% | 1     |     101 | 100.00 | T4      |
+----------+------------+----------------+-------+---------+--------+---------+
1 row in set (0.048 sec)

mysql> 

mysql> DELIMITER $$
mysql> CREATE FUNCTION GetEventCost(in_event_id VARCHAR(5))
    -> RETURNS DECIMAL(10,2)
    -> DETERMINISTIC
    -> BEGIN
    ->     DECLARE event_cost DECIMAL(10,2);
    ->     SELECT price INTO event_cost
    ->     FROM event
    ->     WHERE event_id = in_event_id;
    ->     RETURN event_cost;
    -> END $$
Query OK, 0 rows affected (0.057 sec)

mysql> DELIMITER ;
mysql> 

mysql> SELECT GetEventCost('E5');
+--------------------+
| GetEventCost('E5') |
+--------------------+
|             100.00 |
+--------------------+
1 row in set (0.049 sec)

mysql> 

mysql> SELECT SUM(s.price_per_unit * p.quantity)
    -> FROM purchased p
    -> JOIN stall_items s
    -> ON p.stall_id = s.stall_id AND p.item_name = s.item_name
    -> WHERE p.SRN = 'P1001';
+------------------------------------+
| SUM(s.price_per_unit * p.quantity) |
+------------------------------------+
|                            3773.50 |
+------------------------------------+
1 row in set (0.022 sec)

mysql> 

mysql> DELIMITER $$
mysql> CREATE FUNCTION GetParticipantPurchaseTotal(in_SRN VARCHAR(10))
RETURNS DECIMAL(10,2)
DCREATE FUNCTION GetParticipantPurchaseTotal(in_SRN VARCHAR(10))
    -> RETURNS DECIMAL(10,2)
    -> DETERMINISTIC
    -> BEGIN
    ->     DECLARE total_spent DECIMAL(10,2);
    ->     SELECT SUM(si.price_per_unit * p.quantity) INTO total_spent
    ->     FROM purchased p
    ->     JOIN stall_items si 
    ->       ON p.stall_id = si.stall_id AND p.item_name = si.item_name
    ->     WHERE p.SRN = in_SRN;
    ->     RETURN IFNULL(total_spent, 0);
    -> END $$
Query OK, 0 rows affected (0.059 sec)

mysql> DELIMITER ;
mysql> SELECT GetParticipantPurchaseTotal('P1001');
+--------------------------------------+
| GetParticipantPurchaseTotal('P1001') |
+--------------------------------------+
|                              3773.50 |
+--------------------------------------+
1 row in set (0.067 sec)

mysql> 

