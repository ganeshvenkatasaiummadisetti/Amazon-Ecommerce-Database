# Amazon Ecommerce Database

This repository contains a MySQL-based ecommerce database project inspired by Amazon. It includes database creation, table design, sample data, and SQL queries for basic operations, analytics, joins, subqueries, and business reporting.

## Features
- Creates a relational database with users, products, orders, payments, reviews, wishlist, cart, and shipments
- Seeds sample data for testing and demonstration
- Includes query scripts for CRUD-style exploration, aggregate computing, joins, subqueries, and reports

## Project Structure
- SQL/01_Create_Database.sql - creates the database
- SQL/02_Create_Tables.sql - creates all tables and relationships
- SQL/03_Insert_Data.sql - inserts sample data
- SQL/04_Basic_Queries.sql - basic select queries
- SQL/05_Functions_GroupBy.sql - aggregate queries
- SQL/06_Joins.sql - join queries
- SQL/07_Subqueries.sql - subquery examples
- SQL/08_Reports.sql - business reports
- SQL/09_Testing.sql - validation queries
- SQL/10_Performance_Queries.sql - advanced analytics and performance-oriented queries
- ER_Diagram/ - ER diagram assets
- Screenshots/ - screenshots captured during development

## How to Run
1. Open MySQL Workbench or the MySQL CLI.
2. Run the scripts in order:
   - SQL/01_Create_Database.sql
   - SQL/02_Create_Tables.sql
   - SQL/03_Insert_Data.sql
3. Then run the query scripts as needed.

## Example Commands
```bash
mysql -u root -p
SOURCE SQL/01_Create_Database.sql;
SOURCE SQL/02_Create_Tables.sql;
SOURCE SQL/03_Insert_Data.sql;
```

## SQL Concepts Covered
- Primary keys and foreign keys
- Data types and constraints
- CRUD-style SELECT queries
- Aggregate functions and GROUP BY
- JOIN operations
- Subqueries
- Business report generation
