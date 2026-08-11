INSERT INTO OrderItems (OrderID, ItemID, Quantity, UnitPrice)
SELECT
    o.OrderID,
    m.ItemID,
    FLOOR(1 + RAND() * 3),
    m.Price
FROM Orders o
JOIN MenuItems m
ON o.RestaurantID = m.RestaurantID
WHERE RAND() < 0.45;

SELECT * 
FROM OrderItems;