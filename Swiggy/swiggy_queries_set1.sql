-- Basic SQL Statements 
USE SwiggyDB;

-- 1.  Display all customer details.
SELECT *
FROM Customers;

-- 2.  Display Customer ID, Customer Name, and City.  
SELECT CustomerID,FirstName,LastName,City
FROM Customers;

SELECT CustomerID,
        CONCAT(FirstName, ' ', LastName) AS NAME,
        City
FROM Customers;

-- 3.  Display customers from Chennai.  
SELECT * 
FROM Customers
WHERE City IN ("Chennai");

-- 4.  Display customers from Coimbatore.  
SELECT * 
FROM Customers
WHERE City IN ("Coimbatore");

-- 5.  Display the list of unique customer cities.  
SELECT DISTINCT City
FROM Customers;

-- 6.  Display customers in alphabetical order.  
SELECT *
FROM Customers
ORDER BY FirstName;

-- 7.  Display customers in reverse alphabetical order.  
SELECT *
FROM Customers
ORDER BY FirstName DESC;

-- Display customers City and Area in alphabetical order.  
SELECT *
FROM Customers
ORDER BY City,Area;

-- 8.  Display the first 10 customer records. 
SELECT *
FROM Customers
LIMIT 10;

-- 9.  Display the first five restaurants. 
SELECT *
FROM Restaurants
LIMIT 5;

-- 10. Display restaurants located in Bengaluru.  
SELECT *
FROM Restaurants
WHERE City = "Bengaluru";

-- Filtering Records 
-- 11. Display all menu items.  
SELECT *
FROM MenuItems;

SELECT *
FROM MenuItems
ORDER BY ItemName;

-- 12. Display only vegetarian menu items.  
SELECT *
FROM MenuItems
WHERE IsVeg = TRUE;

-- 13. Display only non-vegetarian menu items.  
SELECT *
FROM MenuItems
WHERE IsVeg = FALSE;

-- 14. Display menu items costing more than ₹300.  
SELECT ItemName,Price,IsVeg,Available
FROM MenuItems
WHERE Price > 300;

-- 15. Display menu items costing less than ₹200.  
SELECT ItemName,Price,IsVeg,Available
FROM MenuItems
WHERE Price < 200;

-- 16. Display menu items priced between ₹200 and ₹400.  
SELECT ItemName,Price,IsVeg,Available
FROM MenuItems
WHERE Price BETWEEN 200 AND 400;

-- 17. Display the ten most expensive menu items.  
SELECT ItemName,Price,IsVeg,Available
FROM MenuItems
ORDER BY Price DESC
LIMIT 10;

-- 18. Display the ten least expensive menu items.  
SELECT ItemName,Price,IsVeg,Available
FROM MenuItems
ORDER BY Price 
LIMIT 10;

-- 19. Display customers whose names begin with the letter 'A'.  
SELECT
    CustomerID,
    CONCAT(FirstName, ' ', LastName) AS Name,
    Gender,
    MobileNo,
    Email,
    DateOfBirth,
    RegistrationDate,
    City,
    Area
FROM Customers
WHERE FirstName LIKE 'A%';

-- 20. Display customers whose names end with "Kumar". 
SELECT
    CONCAT(FirstName, ' ', LastName) AS Name,
    Gender,
    MobileNo,
    Email,
    DateOfBirth,
    RegistrationDate,
    City,
    Area
FROM Customers
WHERE LastName LIKE '%Kumar';

-- Pattern Matching & Conditions 
-- 21. Display menu items containing the word "Chicken". 
SELECT ItemName,Price,IsVeg,Available
FROM MenuItems
WHERE ItemName LIKE "%Chicken%";

-- 22. Display customers from Chennai, Coimbatore, and Madurai. 
SELECT * 
FROM Customers
WHERE City IN ("Coimbatore","Chennai","Madurai");

-- 23. Display customers who are not from Chennai.  
SELECT * 
FROM Customers
WHERE City NOT IN ("Chennai");

-- 24. Display deliveries where the delivery rating is not available.  
SELECT *
FROM Delivery
WHERE DeliveryRating IS NULL;

-- 25. Display deliveries that have received ratings.
SELECT *
FROM Delivery
WHERE DeliveryRating IS NOT NULL;

-- Orders, Payments & Reviews 
-- 26. Display all orders.  
SELECT *
FROM Orders;

-- 27. Display delivered orders.  
SELECT *
FROM Orders
WHERE OrderStatus = "Delivered";

-- 28. Display cancelled orders. 
SELECT *
FROM Orders
WHERE OrderStatus = "Cancelled";

-- 29. Display pending orders.  
SELECT *
FROM Orders
WHERE OrderStatus NOT IN("Delivered","Cancelled");

-- 30. Display completed payments. 
SELECT * 
FROM Payments
WHERE PaymentStatus = "Success"

-- 31. Display failed payments.  
SELECT * 
FROM Payments
WHERE PaymentStatus = "Failed"

-- 32. Display refunded payments.  


-- 33. Display the ten highest payment amounts.  
SELECT *
FROM Payments
ORDER BY Amount DESC
LIMIT 10;

-- 34. Display the ten lowest payment amounts.  
SELECT *
FROM Payments
ORDER BY Amount
LIMIT 10;

-- 35. Display all five-star reviews.  
-- For Delivery Ratings
SELECT *
FROM Delivery
WHERE DeliveryRating = 5;

-- For Reviews Table
SELECT *
FROM Reviews
WHERE FoodRating = 5;

SELECT *
FROM Reviews
WHERE DeliveryRating = 5;

-- 36. Display reviews with ratings less than three. 
SELECT *
FROM Reviews
WHERE FoodRating < 3;

SELECT *
FROM Reviews
WHERE DeliveryRating < 3;

-- 37. Display customer names using the alias "Customer".  
SELECT 
    CustomerID,
    CONCAT(FirstName, ' ', LastName) AS Customer
FROM Customers;

-- 38. Display menu item names using the alias "Food Item".  
SELECT ItemName AS Food_Item
FROM MenuItems;

-- 39. Display menu prices after adding a 5% service charge.  is 1.05
SELECT ItemName,Price,(((Price*5)/100) + Price) AS Added_service_charge
FROM MenuItems;

-- 40. Display the latest ten registered customers. 
SELECT *
FROM Customers
ORDER BY RegistrationDate DESC
LIMIT 10;

-- PART B – Aggregate Functions (Questions 41–60) 
-- 41. Display the total number of registered customers.  
SELECT COUNT(*) AS No_Customers
FROM Customers;

-- 42. Display the total number of restaurants.  
SELECT COUNT(*) AS No_of_Restaurents
FROM Restaurants;

-- 43. Display the total number of customer orders.  
SELECT COUNT(*) AS No_Orders
FROM Orders;

-- 44. Display the total number of completed payments.  
SELECT COUNT(*)
FROM Payments
WHERE PaymentStatus = "Success";

-- 45. Display the total revenue generated through completed payments.  
SELECT SUM(Amount) AS Tot_Revenue
FROM Payments
WHERE PaymentStatus = "Success";

-- 46. Display the average order amount.  
SELECT AVG(TotalAmount)
FROM Orders;

-- 47. Display the highest order amount. 
SELECT MAX(TotalAmount)
FROM Orders;

-- 48. Display the lowest order amount.  
SELECT MIN(TotalAmount)
FROM Orders;

-- 49. Display the average customer review rating.  
SELECT 
    ROUND(AVG(FoodRating)) AS Avg_FoodRating,
    ROUND(AVG(DeliveryRating)) AS Avg_DeliveryRating
FROM Reviews;

-- 50. Display the average review rating rounded to two decimal places.  
SELECT 
    ROUND(AVG(FoodRating),2) AS Avg_FoodRating,
    ROUND(AVG(DeliveryRating),2) AS Avg_DeliveryRating
FROM Reviews;

-- 51. Display the number of customers in each city.  
SELECT City,COUNT(*)
FROM Customers
GROUP BY City;

-- 52. Display the number of restaurants in each city.  
SELECT City,COUNT(*)
FROM Restaurants
GROUP BY City;

-- 53. Display the total revenue generated by each payment method.  
SELECT PaymentMethod,SUM(Amount)
FROM Payments
GROUP BY PaymentMethod; 

 -- not all only revenue

SELECT PaymentMethod,SUM(Amount)
FROM Payments
WHERE PaymentStatus = "Success"
GROUP BY PaymentMethod;

-- 54. Display the number of transactions for each payment method.  
SELECT PaymentMethod,COUNT(*)
FROM Payments
GROUP BY PaymentMethod; 

-- 55. Display the number of reviews for each rating.  
SELECT FoodRating,COUNT(*)
FROM Reviews
GROUP BY FoodRating;

-- 56. Display the number of menu items in each food category.  
SELECT CategoryID,COUNT(ItemName)
FROM MenuItems
GROUP BY CategoryID;

-- 57. Display cities having more than five registered customers.  
SELECT City,COUNT(*) AS Cus_count
FROM Customers
GROUP BY City
HAVING Cus_count > 5;

-- 58. Display payment methods generating revenue greater than ₹20,000. 
SELECT PaymentMethod,SUM(Amount) AS Revenue
FROM Payments
WHERE PaymentStatus = "Success"
GROUP BY PaymentMethod
HAVING Revenue > 20000;

-- 59. Display the average menu price for each food category.  
SELECT CategoryID,ROUND(AVG(Price),2)
FROM MenuItems
GROUP BY CategoryID;

-- 60. Display payment-method-wise transaction count, total revenue, average payment, highest payment, and lowest payment. 

SELECT 
    PaymentMethod,
    COUNT(*),
    SUM(Amount),
    AVG(Amount),
    MAX(Amount),
    MIN(Amount)
FROM Payments
WHERE PaymentStatus = "Success"
GROUP BY PaymentMethod;
