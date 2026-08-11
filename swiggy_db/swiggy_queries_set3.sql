-- Crosschecking Dates and Time
SELECT 
    o.OrderID,
    o.OrderDate,
    o.EstimatedDelivery,
    p.PaymentDate,
    d.AssignedTime,
    d.PickupTime,
    d.DeliveryTime,
    r.ReviewDate
FROM Orders AS o 
INNER JOIN Payments AS p
    ON o.OrderID = p.OrderID
INNER JOIN Reviews AS r 
    ON o.OrderID = r.OrderID
INNER JOIN Delivery As d 
    ON o.OrderID = d.OrderID;

SELECT 
    o.OrderID,
    o.TotalAmount,
    p.Amount
FROM Orders AS o 
INNER JOIN Payments AS p
    ON o.OrderID = p.OrderID;


-- PART E – Advanced SQL (Questions 121–150) 
-- 121.  Display all customers with a row number based on their total spending.  
SELECT 
    ROW_NUMBER() OVER (ORDER BY o.TotalAmount DESC) AS Customer_rank ,
    c.CustomerID,
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    o.TotalAmount
FROM Customers AS c
INNER JOIN Orders AS o 
    ON c.CustomerID = o.CustomerID;

-- 122.  Rank restaurants according to total revenue.  
SELECT 
    RANK() OVER (
        ORDER BY SUM(o.TotalAmount) DESC) AS Restaurant_rank,
    r.RestaurantID,
    r.RestaurantName,
    SUM(o.TotalAmount) AS Tot_revenue
FROM Restaurants AS r 
INNER JOIN Orders AS o 
    ON r.RestaurantID = o.RestaurantID
GROUP BY o.RestaurantID;

-- 123.  Assign a dense rank to customers based on lifetime spending. 
SELECT 
    DENSE_RANK() 
    OVER (
        ORDER BY SUM(o.TotalAmount) DESC 
    ) AS Customer_Rank,
    c.CustomerID,
    c.FirstName,
    SUM(o.TotalAmount) AS Customer_spent
FROM Customers AS c 
INNER JOIN Orders AS o 
    ON c.CustomerID = o.CustomerID
GROUP BY o.CustomerID;

-- 124.  Divide customers into four spending groups using NTILE(). 
SELECT 
    NTILE(4)
    OVER (
        ORDER BY SUM(o.TotalAmount) DESC 
    ) AS Customer_Rank,
    c.CustomerID,
    c.FirstName,
    SUM(o.TotalAmount) AS Customer_spent
FROM Customers AS c 
INNER JOIN Orders AS o 
    ON c.CustomerID = o.CustomerID
GROUP BY o.CustomerID;

-- 125.  Display each payment along with the previous payment amount. 
SELECT 
    c.CustomerID,
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    c.OrderID,
    

-- 126.  Display each payment along with the next payment amount.  


-- 127.  Calculate the running total of completed payments. 
SELECT 
    SUM(Amount) AS running_total_amt
FROM Payments
WHERE PaymentStatus = "Success";

SELECT
    PaymentDate,
    Amount,
    SUM(Amount) OVER (
        ORDER BY PaymentDate
 ) AS Running_Total
FROM Payments
WHERE PaymentStatus = 'Success'
ORDER BY PaymentDate;


-- 128.  Calculate the moving average of payment amounts. 
SELECT 
    PaymentDate,
    Amount,
    ROUND(
        AVG(Amount) OVER (
            ORDER BY PaymentDate
        ),2
    ) AS Moving_avg
FROM Payments;


-- 129.  Using a Common Table Expression (CTE), display restaurants with revenue greater than ₹20,000.  
WITH restaurant_revenue
AS (
SELECT 
    r.RestaurantID,
    r.RestaurantName,
    SUM(p.Amount) AS Revenue
FROM Restaurants AS r 
INNER JOIN Orders AS o 
    ON r.RestaurantID = o.RestaurantID
INNER JOIN Payments AS p 
    ON p.OrderID = o.OrderID
WHERE p.PaymentStatus = "Success"
GROUP BY r.RestaurantID,
    r.RestaurantName
    )
SELECT *
FROM restaurant_revenue
WHERE Revenue > 20000;


-- 130.  Using a Common Table Expression (CTE), display customer-wise total spending.  
WITH customer_spent
AS (
SELECT 
    c.CustomerID,
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    SUM(p.Amount) AS Spent
FROM Customers AS c 
INNER JOIN Orders AS o 
    ON c.CustomerID = o.CustomerID
INNER JOIN Payments AS p 
    ON p.OrderID = o.OrderID
WHERE p.PaymentStatus = "Success"
GROUP BY c.CustomerID,
    Name)
SELECT *
FROM customer_spent;

-- 131.  Display customers whose total spending is greater than the average customer spending.  
WITH customer_spent
AS (
SELECT 
    c.CustomerID,
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    SUM(p.Amount) AS Spent
FROM Customers AS c 
INNER JOIN Orders AS o 
    ON c.CustomerID = o.CustomerID
INNER JOIN Payments AS p 
    ON p.OrderID = o.OrderID
WHERE p.PaymentStatus = "Success"
GROUP BY c.CustomerID,
    Name)
SELECT *
FROM customer_spent
WHERE Spent > 
(SELECT AVG(Spent) FROM customer_spent);

-- 132.  Display orders whose value is greater than the average order value of the same restaurant.  
WITH restaurant_avg 
AS
(SELECT 
    RestaurantID,
    ROUND(AVG(TotalAmount),2) AS Order_value
FROM Orders
GROUP BY RestaurantID)
SELECT *
FROM Orders AS o
WHERE TotalAmount > (
    SELECT Order_value FROM restaurant_avg AS ra
    WHERE ra.RestaurantID = o.RestaurantID
);

-- 133.  Categorize orders as Low, Medium, or High value using the CASE statement. 
SELECT MAX(TotalAmount) FROM Orders;
SELECT MIN(TotalAmount) FROM Orders;
SELECT AVG(TotalAmount) FROM Orders;

-- To divide the TotalAmount into 3 equal parts (tertiles) in MySQL

WITH ntile_groups AS
(SELECT
    TotalAmount,
    NTILE(3) OVER (ORDER BY TotalAmount) AS Three_groups
FROM Orders)
SELECT 
    Three_groups,
    MAX(TotalAmount)
FROM ntile_groups
GROUP BY Three_groups;


SELECT
    *,
    CASE
        WHEN TotalAmount < 560 THEN "Low"
        WHEN TotalAmount BETWEEN 560 AND 1084 THEN "Medium"
        ELSE "High"
    END AS Category
FROM Orders;


-- 134.  Display the total number of completed, pending, failed, and refunded payments using conditional aggregation.  
SELECT 
    PaymentStatus,
    COUNT(PaymentStatus)
FROM Payments
GROUP BY PaymentStatus;

SELECT
    PaymentStatus,
    CASE
        WHEN PaymentStatus = "Success" THEN COUNT(PaymentStatus)
        WHEN PaymentStatus = "Pending" THEN COUNT(PaymentStatus)
        ELSE COUNT(PaymentStatus)
    END AS Count_status
FROM Payments
GROUP BY PaymentStatus;

SELECT
    SUM(CASE WHEN PaymentStatus = "Success" THEN 1 ELSE 0 END) AS Completed,
    SUM(CASE WHEN PaymentStatus = "Pending" THEN 1 ELSE 0 END) AS Completed,
    SUM(CASE WHEN PaymentStatus = "Failed" THEN 1 ELSE 0 END) AS Completed
FROM Payments;

-- 135.  Display customers who have placed at least one order.  
SELECT 
    o.CustomerID,
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    COUNT(o.OrderID) AS count_orders
FROM Customers AS c 
INNER JOIN Orders AS o 
    ON c.CustomerID = o.CustomerID
GROUP BY o.CustomerID,Name
HAVING COUNT(o.OrderID) >= 1;

-- 136.  Display customers who have never placed any order.  
SELECT 
    c.CustomerID,
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    COUNT(o.OrderID) AS count_orders
FROM Customers AS c 
INNER JOIN Orders AS o 
    ON c.CustomerID = o.CustomerID
GROUP BY o.CustomerID,Name
HAVING COUNT(o.OrderID) < 1;

-- 137.  Display the top five restaurants based on revenue.  
WITH restaurant_rev AS 
(SELECT 
    RestaurantID,
    SUM(TotalAmount) AS Revenue
FROM Orders
GROUP BY RestaurantID
ORDER BY Revenue DESC
LIMIT 5)
SELECT 
    r.*,
    rr.Revenue
FROM Restaurants AS r 
INNER JOIN restaurant_rev AS rr
ON rr.RestaurantID = r.RestaurantID;

-- 138.  Display the top ten customers based on lifetime spending.  
WITH customer_spent AS 
(SELECT 
    CustomerID,
    SUM(TotalAmount) AS Revenue
FROM Orders
GROUP BY CustomerID
ORDER BY Revenue DESC
LIMIT 5)
SELECT 
    c.*,
    cs.Revenue
FROM Customers AS c
INNER JOIN customer_spent AS cs
ON cs.CustomerID = c.CustomerID;

-- 139.  Display restaurants having an average customer rating greater than 4.5.  
WITH high_rating AS
(SELECT 
    RestaurantID,
    ROUND(AVG(Rating),1) AS avg_rating
FROM Restaurants
GROUP BY RestaurantID
HAVING avg_rating > 4.5)
SELECT 
    r.*,
    hr.avg_rating
FROM Restaurants AS r 
INNER JOIN high_rating AS hr
ON hr.RestaurantID = r.RestaurantID;

-- 140.  Calculate the Customer Lifetime Value (CLV) for every customer.  
WITH Metrics AS
(
    SELECT 
    CustomerID,
    SUM(TotalAmount) AS cus_spent,
    AVG(TotalAmount) AS spent_avg,
    COUNT(OrderID) AS orders_count,
    DATEDIFF(MAX(OrderDate),MIN(OrderDate)) As days_existing
FROM Orders
GROUP BY CustomerID
),
Cus_cte As
(
    SELECT 
    *,
    ROUND(spent_avg * (orders_count / GREATEST(days_existing, 1)) * 365 ) AS CLV
FROM Metrics
)
SELECT 
    c.CustomerID,
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    cte.*
FROM Customers AS c 
JOIN Cus_cte AS cte 
    ON c.CustomerID = cte.CustomerID;

-- 141.  Display monthly revenue generated through completed payments.  
-- 142.  Display the total number of orders placed during each hour of the day.  
-- 143.  Display the average delivery time for each delivery partner.  
-- 144.  Identify the delivery partner with the lowest average delivery time.  
-- 145.  Rank payment methods based on completed transactions.  
-- 146.  Display each restaurant's revenue along with its percentage contribution to total revenue.  
-- 147.  Display customers who have placed more than five orders.  
-- 148.  Display customers who have ordered from more than one restaurant.  
-- 149.  Prepare a KPI dashboard showing total customers, restaurants, orders, completed payments, and reviews.  
-- 150.  Prepare an executive business report showing restaurant name, total orders, total revenue, average customer rating, and average delivery time. 