# Part 1 – Swiggy Delivery Management System

# Step 1: Create Database

-- =============================================
-- SWIGGY DELIVERY MANAGEMENT SYSTEM
-- PART 1 : DATABASE CREATION
-- MySQL 8.0
-- =============================================

DROP DATABASE IF EXISTS SwiggyDB_new;

CREATE DATABASE SwiggyDB_new;

USE SwiggyDB_new;

# Step 2: Customers Table

CREATE TABLE Customers
(
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50),
    Gender ENUM('Male','Female','Other'),
    MobileNo VARCHAR(15) NOT NULL UNIQUE,
    Email VARCHAR(100) NOT NULL UNIQUE,
    DateOfBirth DATE,
    RegistrationDate DATE NOT NULL,
    City VARCHAR(50),
    Area VARCHAR(100)
);


-- =====================================================
-- Step 3: Restaurants Table
-- =====================================================
# Step 3: Restaurants Table

CREATE TABLE Restaurants
(
    RestaurantID INT AUTO_INCREMENT PRIMARY KEY,
    RestaurantName VARCHAR(100) NOT NULL,
    Cuisine VARCHAR(50) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Area VARCHAR(100) NOT NULL,
    Rating DECIMAL(2,1) NOT NULL
        CHECK (Rating BETWEEN 0.0 AND 5.0),
    OpeningTime TIME NOT NULL,
    ClosingTime TIME NOT NULL,
    CHECK (ClosingTime > OpeningTime),
    UNIQUE (RestaurantName, Area, City)
);

# Step 4: Menu Categories

CREATE TABLE MenuCategories
(
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE,
    CHECK (CategoryName <> '')
);

# Step 5: Menu Items

-- =====================================================
-- Step 5: Menu Items Table
-- =====================================================

CREATE TABLE MenuItems
(
    ItemID INT AUTO_INCREMENT PRIMARY KEY,
    RestaurantID INT NOT NULL,
    CategoryID INT NOT NULL,
    ItemName VARCHAR(100) NOT NULL,
    Price DECIMAL(8,2) NOT NULL
        CHECK (Price > 0),
    IsVeg BOOLEAN NOT NULL,
    Available BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (RestaurantID, ItemName),
    FOREIGN KEY (RestaurantID)
        REFERENCES Restaurants(RestaurantID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    FOREIGN KEY (CategoryID)
        REFERENCES MenuCategories(CategoryID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE INDEX idx_menu_restaurant
ON MenuItems(RestaurantID);

CREATE INDEX idx_menu_category
ON MenuItems(CategoryID);

CREATE INDEX idx_menu_price
ON MenuItems(Price);


# Step 6: Orders

CREATE TABLE Orders
(
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    RestaurantID INT NOT NULL,
    OrderDate DATETIME NOT NULL,
    EstimatedDelivery DATETIME NOT NULL,
    OrderStatus ENUM
    (
        'Placed',
        'Preparing',
        'Picked Up',
        'Delivered',
        'Cancelled'
    ) NOT NULL DEFAULT 'Placed',

    DeliveryAddress VARCHAR(200) NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL DEFAULT 0.00
        CHECK (TotalAmount >= 0),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_orders_restaurant
        FOREIGN KEY (RestaurantID)
        REFERENCES Restaurants(RestaurantID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_delivery_time
        CHECK (EstimatedDelivery > OrderDate)
);

-- Indexes

CREATE INDEX idx_orders_customer
ON Orders(CustomerID);

CREATE INDEX idx_orders_restaurant
ON Orders(RestaurantID);

CREATE INDEX idx_orders_date
ON Orders(OrderDate);

CREATE INDEX idx_orders_status
ON Orders(OrderStatus);

# Step 7: OrderItems

CREATE TABLE OrderItems
(
    OrderItemID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    ItemID INT NOT NULL,
    Quantity INT NOT NULL DEFAULT 1
        CHECK (Quantity > 0),
    UnitPrice DECIMAL(8,2) NOT NULL
        CHECK (UnitPrice > 0),
    CONSTRAINT uq_order_item
        UNIQUE (OrderID, ItemID),

    FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (ItemID)
        REFERENCES MenuItems(ItemID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);


# Step 8: Delivery Partners

CREATE TABLE DeliveryPartners
(
    PartnerID INT AUTO_INCREMENT PRIMARY KEY,
    PartnerName VARCHAR(100) NOT NULL,
    Gender ENUM('Male','Female','Other'),
    MobileNo VARCHAR(15) NOT NULL UNIQUE,
    City VARCHAR(30) NOT NULL,
    VehicleType ENUM
    (
        'Bike',
        'Scooter',
        'Cycle'
    ) NOT NULL,

    JoiningDate DATE NOT NULL,
    Rating DECIMAL(2,1)
        CHECK (Rating BETWEEN 0.0 AND 5.0),
    PartnerStatus ENUM
    (
        'Active',
        'Inactive',
        'On Leave'
    ) NOT NULL DEFAULT 'Active'
);

# Step 10: Delivery

DROP TABLE IF EXISTS Delivery;

CREATE TABLE Delivery
(
    DeliveryID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    PartnerID INT NOT NULL,
    AssignedTime DATETIME NOT NULL,
    PickupTime DATETIME,
    DeliveryTime DATETIME,
    DeliveryStatus ENUM
    (
        'Assigned',
        'Picked Up',
        'Delivered',
        'Cancelled'
    ) NOT NULL DEFAULT 'Assigned',
    DeliveryRating TINYINT
        CHECK (DeliveryRating BETWEEN 1 AND 5),
    FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID),
    FOREIGN KEY (PartnerID)
        REFERENCES DeliveryPartners(PartnerID)
);

# Step 11: Payments

DROP TABLE IF EXISTS Payments;

CREATE TABLE Payments
(
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,

    OrderID INT NOT NULL,

    PaymentMethod ENUM
    (
        'UPI',
        'Credit Card',
        'Debit Card',
        'Cash',
        'Net Banking',
        'Cash on Delivery',
        'Wallet'
    ) NOT NULL,

    PaymentStatus ENUM
    (
        'Success',
        'Pending',
        'Failed',
        'Refunded'
    ) NOT NULL DEFAULT 'Pending',

    PaymentDate DATETIME NOT NULL,

    Amount DECIMAL(10,2) NOT NULL,

    RefundAmount DECIMAL(10,2) DEFAULT 0.00,

    RefundDate DATETIME NULL,

    TransactionID VARCHAR(30) UNIQUE,

    FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);


# Step 12: Reviews

DROP TABLE IF EXISTS Reviews;

CREATE TABLE Reviews
(
    ReviewID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
	CustomerID INT,
	RestaurantID INT,
	ReviewDate DATE,
    FoodRating INT CHECK(FoodRating BETWEEN 1 AND 5),
    DeliveryRating INT CHECK(DeliveryRating BETWEEN 1 AND 5),
    ReviewComment VARCHAR(300),

    FOREIGN KEY(OrderID)
        REFERENCES Orders(OrderID),

    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    FOREIGN KEY (RestaurantID)
        REFERENCES Restaurants(RestaurantID)
);




# Step 13: Useful Indexes

CREATE INDEX idx_customer_city
ON Customers(City);

CREATE INDEX idx_restaurant_city
ON Restaurants(City);

CREATE INDEX idx_order_date
ON Orders(OrderDate);

CREATE INDEX idx_delivery_time
ON Delivery(DeliveryTime);

