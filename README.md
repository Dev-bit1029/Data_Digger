# DATA DIGGER 

## 1. Title
**DATA DIGGER  Customer, Orders & Product Management System**

## 2. Sub-title
A MySQL-based database management project designed to store, manage, update, delete, and analyze customer details, orders, products, and order information using SQL queries.

---

## 3. Features

- **Database Management**
  - Create Database.
  - Select Database.
  - Create Tables.

- **Customer Management**
  - Insert Customer Records.
  - Display Customer Details.
  - Update Customer Address.
  - Search Customer by Name.
  - Delete Customer Records.

- **Orders Management**
  - Store Order Details.
  - Display All Orders.
  - Update Order Amount.
  - Delete Orders.
  - Filter Orders Using Date Range.

- **Product Management**
  - Insert Product Details.
  - Display Products.
  - Sort Products by Price.
  - Update Product Price.
  - Delete Out-of-Stock Products.
  - Filter Products by Price Range.

- **Order Details Management**
  - Store Order and Product Information.
  - Manage Product Quantities.
  - Calculate Subtotal.
  - Calculate Total Revenue.

- **Data Analysis**
  - Find Maximum Order Amount.
  - Find Minimum Order Amount.
  - Calculate Average Order Amount.
  - Calculate Total Revenue.
  - Find Maximum Product Quantity.

---

## 4. Technologies Used

- **MySQL**  Database Management System.
- **SQL**  Structured Query Language.
- **MySQL Command Line**  Execute SQL Queries.

---

## 5. Concepts Used

- Database Creation (`CREATE DATABASE`).
- Table Creation (`CREATE TABLE`).
- Primary Key.
- Foreign Key.
- Auto Increment.
- Data Types (`INT`, `VARCHAR`, `DATE`, `DECIMAL`).
- Insert Records (`INSERT INTO`).
- Display Records (`SELECT`).
- Update Records (`UPDATE`).
- Delete Records (`DELETE`).
- Where Condition (`WHERE`).
- Sorting (`ORDER BY`).
- Grouping (`GROUP BY`).
- Aggregate Functions:
  - `SUM()`
  - `AVG()`
  - `MAX()`
  - `MIN()`
  - `COUNT()`
- Date Filtering (`BETWEEN`).
- Cascading Operations (`ON DELETE CASCADE`).
- Limit Records (`LIMIT`).
- Table Relationships.

---

## 6. How to Use

Follow these steps to execute the project:

1. Open MySQL Command Line or MySQL Workbench.
2. Create the database named `data_digger`.
3. Select the database using the `USE` command.
4. Create the required tables:
   - customer
   - orders
   - products
   - Fields
5. Insert customer, order, and product records.
6. Perform INSERT, SELECT, UPDATE, and DELETE operations.
7. Execute SQL queries to analyze the data.
8. View the final results.

---

## 7. Installation

**Step 1: Install MySQL**

Download MySQL from:

https://dev.mysql.com/downloads/

**Step 2: Open MySQL Command Line**

Log in to your MySQL server.

**Step 3: Create Database**

```sql
CREATE DATABASE IF NOT EXISTS data_digger;

USE data_digger;
```

**Step 4: Create Tables**

Create the customer, orders, products, and Fields tables.

**Step 5: Insert Records**

Insert the sample customer, order, product, and order detail records.

**Step 6: Execute Queries**

Run SQL commands to manage and analyze your database.

---

## 8. Example Output

### Customer Table

```text
+-------------+----------------+-------------------+----------+
| Customer_id | Name           | Email             | Address  |
+-------------+----------------+-------------------+----------+
| 1           | Jay patel      | jay@gmail.com     | Jamnagar |
| 2           | Dhruv Shah     | dhruv@gmail.com   | vapi     |
| 3           | Anil Shah      | anil@gmail.com    | Vadodara |
| 4           | Dev Thakkar    | dev@gmail.com     | Rajkot   |
+-------------+----------------+-------------------+----------+
```

### Orders Table

```text
+----------+------------+-------------+--------------+
| Order_id | Order_date | Customer_id | Total_amount |
+----------+------------+-------------+--------------+
| 101      | 2026-11-05 | 1           | 2500.00      |
| 102      | 2026-11-08 | 2           | 1500.50      |
| 103      | 2026-11-10 | 3           | 4010.00      |
| 104      | 2026-11-12 | 4           | 4500.75      |
+----------+------------+-------------+--------------+
```

### Product Analysis

```text
+--------------+--------------+
| Product_name | MaximumPrice |
+--------------+--------------+
| Laptop       | 55000.00     |
| Iphone       | 150000.00    |
| Keyboard     | 1200.00      |
| Mouse        | 800.00       |
+--------------+--------------+
```

### Total Revenue

```text
+---------------+
| Total_Revenue |
+---------------+
| 5850.00       |
+---------------+
```
---

## 9. Project Structure

```text

│
├── database.sql
│
├── README.md
│
└── data.txt
```

## 10. Author

Dev AnilBhai Thakkar