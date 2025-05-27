/* use food_order_app database */
use food_order_app;

/* 1. Retrieve number of food items for each cuisine */
SELECT c.name AS CuisineName, COUNT(fi.id) AS NumberOfFoodItems
FROM cuisine c
LEFT JOIN fooditem fi ON c.id = fi.cuisineId
GROUP BY c.name;

/* 2. Retrieve category names in the order of highest to lowest no. of food items */
SELECT cat.name AS CategoryName, COUNT(fi.id) AS NumberOfFoodItems
FROM category cat
LEFT JOIN fooditem fi ON cat.id = fi.categoryId
GROUP BY cat.name
ORDER BY NumberOfFoodItems DESC;

/* 3. Retrieve cuisine name as CuisineName, food item name as name FoodItemName and description as Description of all the food items belonging to 'Italian' cuisine */
SELECT c.name AS CuisineName, fi.name AS FoodItemName, fi.description AS Description
FROM cuisine c
JOIN fooditem fi ON c.id = fi.cuisineId
WHERE c.name = 'Italian';

/* 4. Retrieve details of food items, including their name, vegetarian status, and cuisine name, for only those food items that are vegetarian. */
SELECT fi.name AS FoodItemName, fi.isVeg AS IsVegetarian, c.name AS CuisineName
FROM fooditem fi
JOIN cuisine c ON fi.cuisineId = c.id
WHERE fi.isVeg = 1;

/* 5. Retrieve the details of users who have items in their cart along with the total order amount */
SELECT u.*, SUM(ci.fooditemPrice * ci.unitsInCart) AS TotalOrderAmount
FROM user u
JOIN cart c ON u.id = c.userId
JOIN cart_items ci ON c.id = ci.cartId
GROUP BY u.id;

