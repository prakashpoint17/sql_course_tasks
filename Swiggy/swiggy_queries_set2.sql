-- Basic SQL Statements 
USE SwiggyDB_new;

-- PART C – JOIN Queries (Questions 61–90) 
-- 61. Display customer name, order ID, order date, and total amount.  
SELECT 
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Orders AS o 
INNER JOIN Customers AS c
    ON o.CustomerID = c.CustomerID;

-- 62. Display order ID, restaurant name, order date, and order amount.  
SELECT 
    o.OrderID,
    r.RestaurantName,
    o.OrderDate,
    o.TotalAmount
FROM Orders AS o 
INNER JOIN Restaurants AS r
    ON o.RestaurantID = r.RestaurantID;

-- 63. Display menu item name, category name, and price.  
SELECT 
    i.ItemName,
    mc.CategoryName,
    i.Price
FROM MenuItems AS i 
INNER JOIN MenuCategories AS mc
    ON i.CategoryID = mc.CategoryID;

-- 64. Display order ID, payment amount, payment method, and payment status.  
SELECT 
    o.OrderID,
    p.Amount,
    p.PaymentMethod,
    p.PaymentStatus
FROM Payments AS p
INNER JOIN Orders AS o
    ON p.OrderID = o.OrderID

-- 65. Display order ID, delivery partner name, and delivery status.  
SELECT 
    d.OrderID,
    dp.PartnerName,
    d.DeliveryStatus
FROM Delivery AS d
INNER JOIN DeliveryPartners AS dp 
    ON d.PartnerID = dp.PartnerID;

-- 66. Display customer name, review rating, and review comment.  
SELECT 
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    r.FoodRating,
    r.DeliveryRating,
    r.ReviewComment
FROM Reviews AS r
INNER JOIN Customers AS c
    ON c.CustomerID = r.CustomerID;

-- 67. Display restaurant name, review rating, and review comment.  
SELECT 
    r.RestaurantName,
    r.Rating AS RestaurentRating,
    re.FoodRating,
    re.DeliveryRating,
    re.ReviewComment
FROM Reviews AS re
INNER JOIN Restaurants AS r
    ON r.RestaurantID = re.RestaurantID;

-- 68. Display restaurant name, menu item, and menu price.  
SELECT 
    r.RestaurantName,
    i.ItemName,
    i.Price
FROM MenuItems As i 
INNER JOIN Restaurants AS r
    ON i.RestaurantID = r.RestaurantID;

-- 69. Display all customers along with their orders, including customers who have not placed any orders.  
SELECT 
    c.CustomerID,
    c.FirstName,
    o.OrderID,
    oi.OrderItemID,
    oi.ItemID,
    oi.Quantity,
    oi.UnitPrice,
    m.ItemName,
    m.Price
FROM Orders AS o 
LEFT JOIN Customers AS c 
    ON c.CustomerID = o.CustomerID
INNER JOIN OrderItems AS oi
    ON o.OrderID = oi.OrderID
INNER JOIN MenuItems AS m
    ON oi.ItemID = m.ItemID;

-- no items
SELECT 
    c.FirstName,
    o.OrderID
FROM Customers AS c 
LEFT JOIN Orders AS o 
    ON c.CustomerID = o.CustomerID;

-- 70. Display all restaurants along with their menu items.  
SELECT *
FROM Restaurants AS r 
INNER JOIN MenuItems As i
    ON r.RestaurantID = i.RestaurantID;

-- 71. Display all orders with their payment details, including unpaid orders.
SELECT 
    *
FROM Orders AS o 
LEFT JOIN Payments AS p
    ON o.OrderID = p.OrderID;

-- 72. Display all orders with delivery information, including undelivered orders.  
SELECT *
FROM Orders AS o 
LEFT JOIN Delivery AS d 
    ON o.OrderID = d.OrderID;

-- 73. Display all restaurants along with their customer reviews.  
SELECT 
    r.*,
    re.FoodRating,
    re.DeliveryRating,
    re.ReviewComment
FROM Restaurants AS r 
LEFT JOIN Reviews AS re 
    ON r.RestaurantID = re.RestaurantID;

-- 74. Display all menu categories along with their menu items. 
SELECT 
    m.*,
    mi.ItemName,
    mi.Price
FROM MenuCategories As m 
LEFT JOIN MenuItems AS mi
    ON m.CategoryID = mi.CategoryID;

-- 75. Display all payment records with their corresponding orders.  
SELECT 
    p.*,
    o.*
FROM Payments AS p 
LEFT JOIN Orders AS o 
    ON p.OrderID = o.OrderID;

-- 76. Display all reviews with restaurant details.  
SELECT *
FROM Reviews AS re 
LEFT JOIN Restaurants AS r 
    ON re.RestaurantID = r.RestaurantID;

-- 77. Display all delivery records with delivery partner details.  
SELECT *
FROM Delivery AS d  
LEFT JOIN DeliveryPartners As dp 
    ON d.PartnerID = dp.PartnerID;

-- 78. Display customer name, restaurant name, order amount, and payment status.  
SELECT
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    r.RestaurantName,
    o.TotalAmount,
    p.Amount,
    p.PaymentStatus
FROM Customers AS c 
INNER JOIN Orders AS o 
    ON c.CustomerID = o.CustomerID
INNER JOIN Restaurants As r 
    ON o.RestaurantID = r.RestaurantID
INNER JOIN Payments As p 
    ON o.OrderID = p.OrderID;

-- 79. Display customer name, restaurant name, delivery partner name, and delivery status. 
SELECT
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    r.RestaurantName,
    dp.PartnerName,
    d.DeliveryStatus
FROM Customers AS c
INNER JOIN Orders As o
    ON o.CustomerID = c.CustomerID
INNER JOIN Restaurants As r 
    ON o.RestaurantID = r.RestaurantID
INNER JOIN Delivery As d 
    ON o.OrderID = d.OrderID
INNER JOIN DeliveryPartners AS dp
    ON d.PartnerID = dp.PartnerID;

-- 80. Display customer name, restaurant name, payment amount, payment method, and review rating. 
SELECT 
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    r.RestaurantName,
    p.Amount,
    p.PaymentMethod,
    re.FoodRating,
    re.DeliveryRating,
    re.ReviewComment
FROM Customers AS c
INNER JOIN Reviews As re
    ON re.CustomerID = c.CustomerID
INNER JOIN Restaurants As r 
    ON r.RestaurantID = re.RestaurantID
INNER JOIN Payments As p 
    ON re.OrderID = p.OrderID;


-- 81. Display each customer's total number of orders.  
SELECT 
    c.CustomerID,
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    COUNT(o.CustomerID) As Orders_count
FROM Customers As c 
INNER JOIN Orders As o 
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID;

-- 82. Display each restaurant's total number of orders received.  
SELECT 
    r.RestaurantID,
    r.RestaurantName,
    COUNT(o.RestaurantID) As Orders_count
FROM Restaurants As r 
INNER JOIN Orders As o 
    ON r.RestaurantID = o.RestaurantID
GROUP BY r.RestaurantID;

-- 83. Display the total revenue generated by each restaurant.
SELECT 
    r.RestaurantID,
    r.RestaurantName,
    COUNT(o.RestaurantID) As Orders_count,
    SUM(o.TotalAmount)
FROM Restaurants As r 
INNER JOIN Orders As o 
    ON r.RestaurantID = o.RestaurantID
GROUP BY r.RestaurantID;

-- 84. Display the average customer rating for each restaurant.  
SELECT 
    r.RestaurantID,
    r.RestaurantName,
    ROUND(AVG(re.FoodRating)),
    ROUND(AVG(re.DeliveryRating))
FROM Restaurants As r 
INNER JOIN Reviews AS re
    ON r.RestaurantID = re.RestaurantID
GROUP BY r.RestaurantID;

-- 85. Display the total number of deliveries handled by each delivery partner.  
SELECT 
    dp.PartnerID,
    dp.PartnerName,
    COUNT(d.PartnerID) AS Delivery_count
FROM Delivery As d 
INNER JOIN DeliveryPartners As dp
    ON d.PartnerID = dp.PartnerID
GROUP BY d.PartnerID;

-- 86. Display the total payment collected through each payment method.  
SELECT 
    PaymentMethod,
    SUM(Amount) AS Payment_collected
FROM Payments
GROUP BY PaymentMethod;

-- 87. Display customers along with the restaurants they reviewed.  
SELECT 
    c.CustomerID,
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    r.RestaurantID,
    r.RestaurantName,
    re.ReviewComment
FROM Customers AS c 
INNER JOIN Reviews AS re
    ON c.CustomerID = re.CustomerID
INNER JOIN Restaurants AS r
    ON re.RestaurantID = r.RestaurantID;

-- 88. Display restaurant name, city, and average menu price.  
SELECT 
    r.RestaurantID,
    r.RestaurantName,
    r.City,
    AVG(mi.Price) AS Avg_price
FROM Restaurants AS r 
INNER JOIN MenuItems AS mi
    ON r.RestaurantID = mi.RestaurantID
GROUP BY mi.RestaurantID;

-- 89. Display each food category with the number of menu items.  
SELECT 
    m.CategoryName,
    COUNT(mi.ItemID) AS Items_count
FROM MenuCategories AS m 
INNER JOIN MenuItems AS mi
    ON m.CategoryID = mi.CategoryID
GROUP BY mi.CategoryID;

-- 90. Prepare a consolidated order report containing customer, restaurant, payment, and delivery details. 
SELECT 
    CONCAT(c.FirstName , " " , c.LastName) AS Customer_Name,
    c.Email,
    r.RestaurantName,
    r.Cuisine,
    r.Rating,
    o.OrderStatus,
    p.PaymentMethod,
    p.PaymentStatus,
    p.Amount,
    d.DeliveryID,
    d.DeliveryStatus,
    d.DeliveryRating
FROM Customers As c 
INNER JOIN Orders As o 
    ON c.CustomerID = o.CustomerID
INNER JOIN Restaurants As r
    ON r.RestaurantID = o.RestaurantID
INNER JOIN Payments As p
    ON p.OrderID = o.OrderID
INNER JOIN Delivery As d 
    ON d.OrderID = o.OrderID;

-- PART D – Date Functions (Questions 91–120) 

-- 91. Display the current system date.  
SELECT CURDATE();

-- 92. Display the current system time.  
SELECT CURRENT_TIME();

-- 93. Display the current date and time.  
SELECT NOW();

-- 94. Display the system timestamp. 
SELECT CURRENT_TIMESTAMP();

-- 95. Display today's date using the CURRENT_DATE() function.  
SELECT CURRENT_DATE();

-- 96. Display the current timestamp using CURRENT_TIMESTAMP().  
SELECT CURRENT_TIMESTAMP();

-- 97. Display the order year for every order.  
SELECT 
    OrderID,
    YEAR(OrderDate) AS Order_Year
FROM Orders;

-- 98. Display the order month for every order.  
SELECT 
    OrderID,
    MONTH(OrderDate) AS Order_Month
FROM Orders;

-- 99. Display the month name for every order.  
SELECT 
    OrderID,
    MONTHNAME(OrderDate) AS Order_Month_Name
FROM Orders;

-- 100.  Display the day of the month for every order.  
SELECT 
    OrderID,
    DAY(OrderDate) AS Order_Day
FROM Orders;

SELECT 
    OrderID,
    DAYOFMONTH(OrderDate) AS Order_Day
FROM Orders;

-- 101.  Display the weekday name for every order.  
SELECT 
    OrderID,
    DAYNAME(OrderDate) AS weekday_name
FROM Orders;

-- 102.  Display the weekday number for every order.  
SELECT 
    OrderID,
    WEEKDAY(OrderDate) AS weekday_number
FROM Orders;    

-- 103.  Display the week number for every order.  
SELECT 
    OrderID,
    WEEK(OrderDate) AS week_number
FROM Orders;

-- 104.  Display the quarter for every order.  
SELECT 
    OrderID,
    QUARTER(OrderDate) AS quarter
FROM Orders;

-- 105.  Display the day number within the year for every order.  
SELECT 
    OrderID,
    OrderDate,
    DAYOFYEAR(OrderDate) AS Day_no_year
FROM Orders;

-- 106.  Calculate the number of days between the order date and delivery date.  
SELECT 
    OrderID,
    OrderDate,
    EstimatedDelivery,
    DATEDIFF(EstimatedDelivery,OrderDate) AS difference
FROM Orders;


-- 107.  Calculate the delivery duration in minutes.  
SELECT 
    OrderID,
    OrderDate,
    EstimatedDelivery,
    TIMEDIFF(EstimatedDelivery,OrderDate) AS difference
FROM Orders;

-- 108.  Display the expected delivery date by adding two days to the order date.  
SELECT 
    OrderID,
    OrderDate,
    DATE_ADD(OrderDate,INTERVAL 2 DAY) AS Expected_delivery_date
FROM Orders;

-- 109.  Display a reminder date three days before the order date.  
SELECT 
    OrderID,
    OrderDate,
    DATE_SUB(OrderDate,INTERVAL 3 DAY) AS Reminder_date
FROM Orders;

-- 110.  Add seven days to each order date.  
SELECT 
    OrderID,
    OrderDate,
    DATE_ADD(OrderDate,INTERVAL 7 DAY) AS Adding_7_days
FROM Orders;

-- 111.  Subtract five days from each order date.  
SELECT 
    OrderID,
    OrderDate,
    DATE_SUB(OrderDate,INTERVAL 5 DAY) AS Subracting_5_days
FROM Orders;

-- 112.  Display all orders placed during the last thirty days.  

SELECT 
    *
FROM Orders
WHERE OrderDate
    BETWEEN
    (DATE_SUB((SELECT MAX(OrderDate) FROM Orders),INTERVAL 29 DAY))
    AND 
    (SELECT MAX(OrderDate) FROM Orders);

-- 113.  Display the order date in DD-MM-YYYY format.  
SELECT 
    OrderID,
    OrderDate,
    DATE_FORMAT(OrderDate,'%d-%m-%Y') AS Formated_data
FROM Orders

-- 114.  Display the order month and year in "Month YYYY" format. 
SELECT 
    OrderID,
    OrderDate,
    CONCAT(MONTHNAME(OrderDate)," ",YEAR(OrderDate))
FROM Orders

SELECT 
    OrderID,
    OrderDate,
    DATE_FORMAT(OrderDate,'%M %Y') AS Formated_data
FROM Orders

-- 115.  Display monthly revenue generated from completed payments.  
SELECT 
    MONTHNAME(PaymentDate) AS month_name,
    SUM(Amount) AS Revenues
FROM Payments
WHERE PaymentStatus = "Success"
GROUP BY MONTH_name;
    

-- 116.  Display the daily order count.  
SELECT 
    DATE(OrderDate),
    COUNT(*)
FROM Orders
GROUP BY DATE(OrderDate);
    
-- 117.  Display the total number of orders placed each month.  
SELECT 
    MONTHNAME(OrderDate) AS Month_ordered,
    COUNT(OrderID) AS Orders_count
FROM Orders
GROUP BY Month_ordered;

-- 118.  Display the total number of orders placed on each weekday.  
SELECT 
    WEEKDAY(OrderDate) AS Weekday,
    DAYNAME(OrderDate) AS Weekday_name,
    COUNT(OrderID) AS Orders_count
FROM Orders
GROUP BY weekday, weekday_name;

-- 119.  Display the average delivery time in minutes. 
SELECT
    OrderID,
    OrderDate,
    EstimatedDelivery,
    TIMEDIFF(EstimatedDelivery,OrderDate) AS delivery_time
FROM Orders;

WITH delivery_time_diff 
AS (SELECT
    OrderID,
    OrderDate,
    EstimatedDelivery,
    TIMEDIFF(EstimatedDelivery,OrderDate) AS delivery_time
FROM Orders)
SELECT AVG(delivery_time) AS delivery_time
FROM delivery_time_diff;


-- 120.  Prepare a monthly business summary showing total orders, revenue, and average order value.
SELECT 
    MONTH(OrderDate) AS months_no,
    MONTHNAME(OrderDate) AS months_name,
    COUNT(*),
    SUM(TotalAmount),
    AVG(TotalAmount)
FROM Orders
GROUP BY months_no,months_name;

