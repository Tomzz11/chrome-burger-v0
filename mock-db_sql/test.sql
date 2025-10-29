
-- SELECT * 
-- FROM menuitems
-- WHERE category = 'Burger';

-- SELECT name, Price
-- FROM MenuItems
-- ORDER BY Price DESC;

-- SELECT *, Price
-- FROM MenuItems
-- ORDER BY Price DESC;


-- SELECT name, price
-- FROM MenuItems
-- ORDER BY price ASC
-- LIMIT 3;


-- SELECT
--     o.order_id,
--     o.order_date,
--     o.total_price,
--     s.first_name,
--     s.last_name
-- FROM
--     Orders o
-- JOIN
--     Staff s ON o.staff_id = s.staff_id
-- WHERE
--     o.staff_id = 1
-- ORDER BY
--     o.order_date;


-- SELECT
--     s.first_name,
--     s.last_name,
--     COUNT(o.order_id) AS total_orders_processed
-- FROM Staff s
-- JOIN Orders o ON s.staff_id = o.staff_id
-- GROUP BY s.staff_id, s.first_name, s.last_name
-- ORDER BY total_orders_processed DESC, s.last_name;


-- Write a query to calculate the total revenue for each day of sales.

-- SELECT 
--     DATE(order_date) AS sale_date,
--     COUNT(order_id) AS total_orders,
--     SUM(total_price) AS total_revenue
-- FROM 
--     Orders
-- GROUP BY 
--     DATE(order_date)
-- ORDER BY 
--     sale_date ASC;


-- // 8
-- SELECT
--     DATE(order_date) AS sales_day,
--     SUM(total_price) AS daily_revenue
-- FROM Orders
-- GROUP BY sales_day
-- ORDER BY sales_day;



-- // 9 
-- SELECT
--     mi.name AS menu_item_name,
--     SUM(oi.quantity) AS total_times_ordered
-- FROM OrderItems oi
-- JOIN MenuItems mi ON oi.item_id = mi.item_id
-- GROUP BY mi.item_id, mi.name
-- ORDER BY total_times_ordered DESC
-- LIMIT 1;




-- // 10 
-- SELECT
--     i.name AS ingredient_name,
--     ri.quantity_needed,
--     i.unit
-- FROM MenuItems mi
-- JOIN RecipeItems ri ON mi.item_id = ri.item_id
-- JOIN Ingredients i ON ri.ingredient_id = i.ingredient_id
-- WHERE mi.name = 'Bacon Cheeseburger';






