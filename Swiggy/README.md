# Swiggy Database Project

## About this Project

This repository contains a complete MySQL database project for a simplified Swiggy-style food delivery application. It includes SQL scripts to create the database, define tables, insert sample data, and run query exercises.

The focus is on practical database design, data population, and SQL query practice that mirrors real-world food delivery reporting needs.

## Project Structure

- `01_Create_Database.sql` - Creates the database and all required tables.
- `02_Insert_Customers.sql` - Inserts sample customer records.
- `03_Insert_Restaurants.sql` - Inserts sample restaurant records.
- `04_Insert_MenuCategories.sql` - Inserts menu categories for restaurants.
- `05_Insert_MenuItems.sql` - Inserts menu item records.
- `06_Insert_Orders.sql` - Inserts order header records.
- `06_2_Insert_OrderItems.sql` - Inserts order item details for each order.
- `07_Insert_DeliveryPartners.sql` - Inserts delivery partner records.
- `08_Insert_Delivery.sql` - Inserts delivery assignment and status records.
- `09_Insert_Payments.sql` - Inserts payment transaction records.
- `10_Insert_Reviews.sql` - Inserts customer reviews for restaurants and orders.
- `swiggy_queries_set1.sql` - Query exercises set 1.
- `swiggy_queries_set2.sql` - Query exercises set 2.
- `swiggy_queries_set3.sql` - Query exercises set 3.
- `Questions.pdf` - Problem set and query requirements for the database project.

## Database Details

This project is designed for MySQL and models the following core entities:

- Customers
- Restaurants
- Menu Categories
- Menu Items
- Orders
- Order Items
- Delivery Partners
- Deliveries
- Payments
- Reviews

## Setup Instructions

1. Open MySQL or MySQL Workbench.
2. Run `01_Create_Database.sql` first to create the database and tables.
3. Execute the insert scripts in the following order:
   - `02_Insert_Customers.sql`
   - `03_Insert_Restaurants.sql`
   - `04_Insert_MenuCategories.sql`
   - `05_Insert_MenuItems.sql`
   - `06_Insert_Orders.sql`
   - `06_2_Insert_OrderItems.sql`
   - `07_Insert_DeliveryPartners.sql`
   - `08_Insert_Delivery.sql`
   - `09_Insert_Payments.sql`
   - `10_Insert_Reviews.sql`
4. Verify that data is loaded correctly by querying each table.

## Topics Covered

- Database schema design for food delivery operations
- Table creation using MySQL DDL
- Primary keys, foreign keys, and referential integrity
- Inserting sample data with SQL DML
- Working with customers, restaurants, menu categories, and items
- Capturing orders, order items, payment records, and delivery assignments
- Writing SELECT queries, joins, aggregations, and subqueries
- Analyzing order history, revenue, delivery performance, and reviews
- Practice query sets for beginner to advanced MySQL skills

## Critical Areas

- Run the scripts in the correct order to avoid foreign key insertion errors.
- Confirm the database and table names match the names used in the scripts.
- Verify that key lookup tables (`Customers`, `Restaurants`, `MenuCategories`, `MenuItems`) are loaded before dependent tables.
- Check data consistency across orders, delivery assignments, payments, and reviews.
- Use `SHOW TABLES;`, `DESCRIBE <table_name>;`, and `SELECT COUNT(*) FROM <table_name>;` to validate schema and data.
- For debugging, inspect insert scripts if a later table fails due to missing referenced rows.

## Excel-style Query Highlights

These query files are useful for building Excel-style analysis workflows and can be adapted to spreadsheet reporting:

- `swiggy_queries_set1.sql`
  - Basic customer order retrievals
  - Restaurant menu and order joins
  - Simple filters and selections
- `swiggy_queries_set2.sql`
  - Aggregations like total revenue and item counts
  - Grouped summaries by restaurant, customer, or delivery partner
  - Subqueries for conditional and comparative logic
- `swiggy_queries_set3.sql`
  - Advanced analytics for delivery performance and ratings
  - Reporting queries that mirror dashboard KPIs
  - Revenue trends, top-performing restaurants, and review summaries

Use these query sets to highlight the same metrics you might build in Excel: totals, averages, rankings, growth comparisons, and grouped summaries.

## Critical Points

- Run the scripts in the correct order to avoid foreign key insertion errors.
- Confirm the database and table names match the names used in the scripts.
- Check each insert file for dependencies on previously created records.
- Use `SHOW TABLES;`, `DESCRIBE <table_name>;`, and `SELECT COUNT(*) FROM <table_name>;` for verification.
- If using MySQL Workbench, execute scripts sequentially or import them in the file order.
- Keep the sample data consistent across orders, payments, and deliveries for accurate query results.

## Query Practice

The folder includes three query sets:

- `swiggy_queries_set1.sql`: Basic SELECT queries and joins.
- `swiggy_queries_set2.sql`: Intermediate queries with aggregations, filtering, and subqueries.
- `swiggy_queries_set3.sql`: Advanced analytics, grouping, and reporting queries.

Use these files to practice:

- retrieving customer orders
- calculating restaurant revenue
- analyzing delivery performance
- joining customer, order, and payment data
- summarizing review ratings

## Usage Notes

- This project is intended for learning SQL database design, data insertion, and query writing in MySQL.
- Adjust any database or table names if your local MySQL environment uses different conventions.
- If a script fails, re-run the earlier scripts and verify the data relationships carefully.

## License

This project is for educational use only.
