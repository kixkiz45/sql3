/*use food_order_app database */
use food_order_app;

/* 1. Display all cuisine names. */
SELECT name FROM cuisine;

/* 2. Display description of 'Cake' category. */
SELECT description FROM category WHERE name = 'Cake';

/* 3. Select all restaurants where restaurant names end with 'Junction'. */
SELECT * FROM restaurant WHERE name LIKE '%Junction';

/* 4. Display details of all vegetarian fooditems. */
SELECT * FROM fooditem WHERE isVeg = 1;  -- Assuming boolean type for isVeg

/* 5. Retrieve all menu items with food items that have a price equal to or less than $10. */
SELECT mi.*
FROM menu_items mi
WHERE mi.fooditemPrice <= 10.00;

/* 6.Retrieve cartId having the maximum number of food items.*/
SELECT cartId FROM cart_items GROUP BY cartId ORDER BY COUNT(*) DESC LIMIT 1;

/* 7. Retrieve all the shipping details where emailId contains 'doe'. */
SELECT * FROM shippingDetails WHERE emailId LIKE '%doe%';

/* 8. Retrieve the order with the highest price. */
SELECT * FROM `order` ORDER BY orderTotalPrice DESC LIMIT 1;

/* 9. Retrieve the most recently updated order. */
SELECT * FROM `order` ORDER BY updatedTs DESC LIMIT 1;

/* 10. How many total units of food items were purchased in orderId 1? */
SELECT SUM(unitsPurchased) AS total_units_purchased
FROM order_items
WHERE orderId = 1;
