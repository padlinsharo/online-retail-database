# Online Retail Store Database
**Week 1 – Virtual SQL Developer Internship: Database Planning and Schema Design**

## Project overview
This project models a small online retail store. It organizes customers, delivery addresses, product categories, products, orders, order items, and payments.

## Tables
- `CUSTOMER` – customer profile/contact information
- `ADDRESS` – delivery addresses belonging to customers
- `CATEGORY` – product categories
- `PRODUCT` – catalogue, price, and stock
- `ORDERS` – order header, customer, address, status, date
- `ORDER_ITEM` – products and quantities in an order; preserves purchase-time unit price
- `PAYMENT` – payment method, amount, status, transaction reference

## Relationships
- Customer 1-to-many Addresses
- Customer 1-to-many Orders
- Category 1-to-many Products
- Orders 1-to-many Order Items
- Product 1-to-many Order Items
- Orders 1-to-many Payments

`ORDER_ITEM` resolves the many-to-many relationship between Orders and Products.

## Normalization
The design aims for 3NF. In 1NF, each attribute holds a single value and each product in an order is a separate row. In 2NF, order header and line-item details are separated. In 3NF, descriptive attributes stay in their own entity tables, reducing repetition and update anomalies.

## Indexing
Indexes are included on selected foreign keys and `ORDERS(customer_id, order_date)` to support common joins and customer order-history searches. Oracle primary-key and unique constraints also create supporting indexes. Indexes should be reviewed against actual query patterns.

## Files
- `schema.sql` – table definitions, constraints, indexes
- `sample_data.sql` – sample records
- `queries.sql` – example SELECT queries
- `ERD.png` – Entity Relationship Diagram

## How to run (Oracle SQL)
1. Connect to your Oracle schema using SQL*Plus or SQL Developer.
2. Run `schema.sql` first.
3. Run `sample_data.sql` after creating the tables.
4. Execute statements in `queries.sql` to explore the data.

Sample insert IDs assume a fresh schema. This is a practice schema, not a production e-commerce database.
