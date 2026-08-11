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
    ON o.OrderID = p.OrderID
WHERE o.TotalAmount != p.Amount;


-- PART E – Advanced SQL (Questions 121–150) 
-- 121.  Display all customers with a row number based on their total spending.  
SELECT 
    ROW_NUMBER() OVER (ORDER BY SUM(o.TotalAmount) DESC) AS Customer_rank ,
    c.CustomerID,
    CONCAT(c.FirstName , " " , c.LastName) AS Name,
    SUM(o.TotalAmount)
FROM Customers AS c
INNER JOIN Orders AS o 
    ON c.CustomerID = o.CustomerID;

WITH row_num_tab AS
(SELECT
    o.CustomerID,
    ROW_NUMBER () OVER(ORDER BY SUM(o.TotalAmount) DESC) AS row_no,
    SUM(o.TotalAmount)
FROM Customers AS c
INNER JOIN Orders AS o 
    ON c.CustomerID = o.CustomerID
GROUP BY o.CustomerID)

SELECT * 
FROM row_num_tab
WHERE row_no <= 3;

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
-- LAG() function is used to access data from a previous row in the same result set without the use of a self-join.
SELECT 
    *,
    LAG(Amount)
    OVER (ORDER BY PaymentId)
    AS Prev_record
FROM Payments;

-- 126.  Display each payment along with the next payment amount.  
SELECT 
    *,
    LEAD(Amount)
    OVER (ORDER BY PaymentId)
    AS Prev_record
FROM Payments;

-- 127.  Calculate the running total of completed payments. OR cumulative total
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
    ON c.CustomerID = cte.CustomerID
ORDER BY cte.CLV DESC;

-- 141.  Display monthly revenue generated through completed payments.  
SELECT
    MONTH(PaymentDate) AS month_name,
    SUM(Amount)
FROM Payments AS p 
WHERE PaymentStatus = "Success"
GROUP BY month_name;

-- By restaurants
SELECT
    r.RestaurantID,
    MONTH(PaymentDate) AS month_name,
    SUM(Amount)
FROM Payments AS p 
INNER JOIN Orders AS o 
    ON o.OrderID = p.OrderID
INNER JOIN Restaurants AS r 
    ON r.RestaurantID = o.RestaurantID
WHERE PaymentStatus = "Success"
GROUP BY month_name,r.RestaurantID;

-- 142.  Display the total number of orders placed during each hour of the day.  
SELECT 
    HOUR(OrderDate) AS HourPart, 
    COUNT(*) AS Order_count
FROM Orders
GROUP BY HOUR(OrderDate)
ORDER BY HourPart;

-- 143.  Display the average delivery time for each delivery partner.  
SELECT 
    dp.PartnerID,
    dp.PartnerName,
    AVG(TIMEDIFF(d.DeliveryTime,d.AssignedTime)) AS delivery_avg
FROM Delivery AS d 
INNER JOIN DeliveryPartners AS dp 
    ON dp.PartnerID = d.PartnerID
GROUP BY dp.PartnerID,
        dp.PartnerName;

-- 144.  Identify the delivery partner with the lowest average delivery time.  
SELECT 
    dp.PartnerID,
    dp.PartnerName,
    AVG(TIMEDIFF(d.DeliveryTime,d.AssignedTime)) AS delivery_avg
FROM Delivery AS d 
INNER JOIN DeliveryPartners AS dp 
    ON dp.PartnerID = d.PartnerID
GROUP BY dp.PartnerID,
        dp.PartnerName
ORDER BY delivery_avg
    LIMIT 1;

-- 145.  Rank payment methods based on completed transactions.  
SELECT
    PaymentMethod,
    SUM(Amount) AS TotalTransactions,
    RANK() OVER (
        ORDER BY SUM(Amount) DESC
    ) AS PaymentRank
FROM Payments
WHERE PaymentStatus = 'Success'
GROUP BY PaymentMethod;

-- 146.  Display each restaurant's revenue along with its percentage contribution to total revenue.  

SELECT 
    RestaurantID,
    SUM(TotalAmount) AS total_revenue,
    (
        (SUM(TotalAmount) /
        (SELECT SUM(TotalAmount) 
        FROM Orders))
        * 100)  As contribution_percent
FROM Orders
GROUP BY RestaurantID;

-- verification
WITH cont_perc AS 
(SELECT 
    RestaurantID,
    SUM(TotalAmount) AS total_revenue,
    (
        (SUM(TotalAmount) /
        (SELECT SUM(TotalAmount) 
        FROM Orders))
        * 100)  As contribution_percent
FROM Orders
GROUP BY RestaurantID)

SELECT 
    SUM(contribution_percent)
FROM cont_perc;

-- 147.  Display customers who have placed more than five orders.  
SELECT 
    o.CustomerID,
    COUNT(o.OrderID)
FROM Orders AS o
GROUP BY o.CustomerID
HAVING COUNT(o.OrderID) >= 5;

-- 148.  Display customers who have ordered from more than one restaurant.  
SELECT 
    CustomerID,
    COUNT(RestaurantID) AS orders_count
FROM Orders
GROUP BY CustomerID
HAVING COUNT(RestaurantID) > 1;

-- 149.  Prepare a KPI dashboard showing total customers, restaurants, orders, completed payments, and reviews.  

WITH cus_tab AS
(SELECT
    COUNT(*) AS cus_count
FROM Customers),
res_tab AS
(SELECT
    COUNT(*) AS res_count
FROM Restaurants),
order_tab AS
(SELECT
    COUNT(*) AS orders_count
FROM Orders),
payment_tab AS 
(SELECT
    COUNT(*) AS completed_payments
FROM Payments
WHERE PaymentStatus = "Success"),
rew_tab AS
(SELECT
    COUNT(*) As review_count
FROM Reviews)
SELECT * FROM 
cus_tab,res_tab,order_tab,payment_tab,rew_tab;

-- 150.  Prepare an executive business report showing restaurant name, total orders, total revenue, average customer rating, and average delivery time. 
SELECT
    r.RestaurantID,
    r.RestaurantName,
    COUNT(o.OrderID),
    SUM(TotalAmount),
    ROUND(AVG(Rating),1),
    SEC_TO_TIME(AVG(TIME_TO_SEC(TIMEDIFF(DeliveryTime,AssignedTime))))
FROM Restaurants AS r 
INNER JOIN Orders AS o 
    ON o.RestaurantID = r.RestaurantID
INNER JOIN Delivery AS d 
    ON o.OrderID = d.OrderID
GROUP BY r.RestaurantID,r.RestaurantName;


SELECT
    r.RestaurantID,
    r.RestaurantName,
    COUNT(o.OrderID),
    SUM(TotalAmount),
    ROUND(AVG(Rating),1),
    SEC_TO_TIME(AVG(TIMEDIFF(d.DeliveryTime,d.AssignedTime)))
FROM Restaurants AS r 
INNER JOIN Orders AS o 
    ON o.RestaurantID = r.RestaurantID
INNER JOIN Delivery AS d 
    ON o.OrderID = d.OrderID
GROUP BY r.RestaurantID,r.RestaurantName;

SELECT 
    SEC_TO_TIME(AVG(TIME_TO_SEC(TIMEDIFF(DeliveryTime,AssignedTime))))
FROM Delivery;