# SQL E-Commerce Sales Analysis
This project uses SQL to analyze customer behavior, product performance, and revenue trends within a simulated e-commerce environment. It demonstrates the core analytical and technical skills expected of a data analyst: querying relational databases, extracting insights, understanding business context, and structuring an end-to-end analysis.

## Project Overview
The purpose of this project is to explore key business questions that an e-commerce company would care about, including:
- Which product categories generate the most revenue?
- Who are the highest-value customers?
- How do customers differ by age, gender, and order behavior?
- What payment methods are most frequently used?
- What products are most profitable or fastest-moving?

The project is designed to simulate a real-world scenario where a data analyst uses SQL to:
- Navigate multiple related tables
- Combine data with joins
- Compute revenue metrics
- Rank customers and products
- Identify behavioral patterns
- Derive actionable business insights

SQLite is used as the database engine due to its simplicity and portability.

## Dataset Description
The dataset contains four main tables that represent a simplified e-commerce system. Each table reflects real business data structures used in retail and online sales environments.

## customers
Contains demographic and account information for each customer:
- customer_id (unique identifier)
- first_name
- last_name
- gender
- age
- signup_date
## products
Contains product-level data:
- product_id (unique identifier)
- product_name
- category
- unit_cost
## orders
Contains transactional order information:
- order_id (unique identifier)
- customer_id (foreign key)
- order_date
- payment_method
- order_status
## order_items
Contains line-level purchase data for each order:
order_item_id (unique identifier)
- order_id (foreign key)
- product_id (foreign key)
- quantity
- price (unit sale price)
## Entity Relationship Description
The Entity Relationship Diagram (ERD) describes how the tables in the database relate to each other, showing the flow of data between customers, their orders, the items in those orders, and the products being purchased.
- A single customer can place many orders.
- Each order can contain multiple order items.
- Each order item refers to exactly one product.

In database terms:
- customers is related to orders by a one-to-many relationship.
- orders is related to order_items by a one-to-many relationship.
- order_items is related to products by a many-to-one relationship.
## How to Run the Project
To run this project locally:

### Step 1: Verify SQLite is installed
Run the following in your terminal:
sqlite3 --version

### Step 2: Build the database
Navigate into the project's root folder and run:
sqlite3 dataset/ecommerce.db < dataset/ecommerce.sql
This creates the SQLite database file containing all tables and data.

### Step 3: Open the database
sqlite3 dataset/ecommerce.db

### Step 4: View the tables
.tables

You can now execute all SQL queries in the queries/ folder against this database.
## SQL Skills Demonstrated
This project demonstrates a wide range of SQL skills expected in data analyst roles:

### Joins
- Combining customers, orders, items, and products
- Understanding multi-table relationships
- Performing inner joins and multi-step joins
### Aggregations
- Total revenue
- Average order value
- Units sold per product
- Category-level revenue
- Customer-level spend summaries
### Window Functions
- Ranking customers by total spend (RANK, ROW_NUMBER)
- Ranking top products within each category
- Creating revenue percentiles (NTILE)
- Calculating cumulative monthly revenue
### CTEs (Common Table Expressions)
- Breaking complex logic into readable steps
- Monthly customer behavior patterns
- RFM segmentation components
### Subqueries
- Calculating per-order revenue
- Identifying top customers
- Deriving customer lifetime metrics
### Date and String Manipulation
- Extracting month values
- Computing recency using date differences
- Grouping by month or category

Together, these skills show proficiency in writing clean, effective SQL and performing real-world business analysis.