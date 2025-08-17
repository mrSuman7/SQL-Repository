# 📊 Ecommerce Analytics (SQL Project)

## 📌 Overview  
This project demonstrates an **Ecommerce Analytics Database** built using **MySQL**.  
It manages customers, their orders, and provides useful analytical queries for insights into sales performance.  
The project is designed to showcase SQL database design, relationships, and query skills.

---

## 🛠️ Features  
- Create a database schema for an **Ecommerce system**  
- Manage **customers** and their **orders**  
- Perform **SQL queries** to analyze data  
- Demonstrates **Joins, Aggregations, and Grouping**

---

## 🗂️ Database Schema  

### **Tables**
1. **customers**  
   - `customer_id` (Primary Key)  
   - `name`  
   - `email`  

2. **orders**  
   - `order_id` (Primary Key)  
   - `customer_id` (Foreign Key → customers.customer_id)  
   - `amount`  
   - `order_date`  

---

## 📜 SQL Files  

- **`01_create_database.sql`** → Creates the database and tables  
- **`02_insert_data.sql`** → Inserts sample records  
- **`03_queries.sql`** → Analytical queries  

---

## 🔍 Example Queries  

```sql
-- 1. Get all customers
SELECT * FROM customers;

-- 2. Find total amount spent by each customer
SELECT c.name, SUM(o.amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;

-- 3. Find the highest order value
SELECT MAX(amount) AS highest_order
FROM orders;

-- 4. Find orders placed in the last 30 days
SELECT * 
FROM orders 
WHERE order_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);
