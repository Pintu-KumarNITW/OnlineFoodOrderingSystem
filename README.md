# 🍔 Online Food Ordering System | MySQL Database Project

<p align="center">
  <img src="Cover%20Image.png" alt="Online Food Ordering System" width="850"/>
</p>

<p align="center">
  <b>A Relational Database Management System (RDBMS) Project using MySQL</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Database-MySQL-blue?style=for-the-badge&logo=mysql&logoColor=white"/>
  <img src="https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Project-DBMS-green?style=for-the-badge"/>
</p>

## 📌 Project Overview

The **Online Food Ordering System** is a database management project developed using MySQL to manage the core operations of an online food ordering platform.

The project focuses on designing and implementing a structured relational database to handle customers, restaurants, food menus, orders, and payments efficiently.

It demonstrates practical applications of DBMS concepts, including database design, table relationships, SQL queries, normalization, joins, constraints, stored procedures, and indexing.

## 🎯 Project Objectives

- Design a structured relational database for an online food ordering platform.
- Manage customer, restaurant, menu, order, and payment information.
- Establish relationships between entities using primary and foreign keys.
- Perform data retrieval and manipulation using SQL queries.
- Apply database normalization to reduce redundancy.
- Improve query performance through indexing and optimized SQL operations.

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| MySQL | Relational Database Management System |
| SQL | Database queries and operations |
| ER Diagram | Database structure and relationships |
| DFD | Data flow representation |
| Use Case Diagram | System functionality representation |

## 🗂️ Database Modules

The database is organized around the following major entities:

- **Customers:** Stores customer profiles and addresses (passwords stored as hashes).
- **Restaurants:** Maintains restaurant details, timings and rating.
- **Menu Items:** Manages food items, prices, categories and availability.
- **Orders & Order Items:** Order header plus line items (price snapshot per item).
- **Payments:** Payment method, status and amount per order.
- **Delivery Partners:** Rider details and Available/Busy status.
- **Reviews:** Customer ratings and comments per restaurant.

## ✨ Key Features

- Relational database design with multiple interconnected tables.
- Primary key and foreign key constraints.
- SQL operations including INSERT, UPDATE, DELETE, and SELECT.
- Complex queries using JOIN operations.
- Aggregate functions and GROUP BY clauses.
- Subqueries for advanced data retrieval.
- Stored procedures for reusable database operations.
- Triggers for validation and automation (order totals, restaurant ratings, rider availability).
- Views for reporting, cursors, and stored functions (GST bill, revenue, age, etc.).
- Transactions with COMMIT, ROLLBACK and SAVEPOINT.
- Indexing for improved query performance.
- Database normalization to maintain data consistency.

## 🧠 Design Notes

- **Passwords** are stored as hashes (`Password_Hash`, SHA2 in the sample data). A real application would hash with bcrypt/argon2 in the app layer.
- **Order totals** are never typed by hand: triggers on `Order_Item` keep `Orders.Total_Amount = SUM(quantity x price)`.
- **`Order_Item.Price`** is a snapshot of the menu price at order time, so later price changes do not alter old orders.
- **Restaurant rating** is a deliberate denormalization, kept up to date by a trigger after each review.
- **Rider status** is automatic: Busy when assigned, Available again only after their last active order is Delivered or Cancelled.
- **Payments:** an order can have several payment attempts (for example Failed, then Paid), so the relationship is one-to-many.
- `Place_New_Customer_Order` validates the item, restaurant and rider, then runs customer + order + item creation as one transaction that rolls back on any error.

## 🔍 Sample Queries

```sql
-- Revenue of delivered orders per restaurant
SELECT Restaurant_Name(Restaurant_ID) AS Restaurant, Restaurant_Revenue(Restaurant_ID) AS Revenue
FROM Restaurant ORDER BY Revenue DESC;

-- Active orders through a view
SELECT * FROM Order_Details_View WHERE Order_Status NOT IN ('Delivered','Cancelled');

-- Bill with 5% GST for one order
SELECT Total_Amount, Final_Bill(Total_Amount) AS Bill_With_GST FROM Orders WHERE Order_ID = 1;

-- Available riders
CALL Available_Delivery();
```

## 📊 Database Design & Diagrams

### 1. Entity Relationship Diagram (ER Diagram)

The ER diagram illustrates the entities, attributes, primary keys, foreign keys, and relationships within the database.

<p align="center">
  <img src="er%20diagram.png" alt="Entity Relationship Diagram" width="850"/>
</p>

### 2. Data Flow Diagram (DFD)

The Data Flow Diagram represents how information moves between customers, restaurants, orders, and the database.

<p align="center">
  <img src="Data%20flow%202.png" alt="Data Flow Diagram" width="850"/>
</p>

### 3. Use Case Diagram

The Use Case Diagram represents the major interactions between system users and the online food ordering platform.

<p align="center">
  <img src="Use%20Case%20Diagram.png" alt="Use Case Diagram" width="850"/>
</p>

## ⚙️ How to Run the Project

Follow these steps to execute the project on your local machine.

**Step 1: Clone the Repository**

```bash
git clone https://github.com/Pintu-KumarNITW/OnlineFoodOrderingSystem.git
```

**Step 2: Navigate to the Project Directory**

```bash
cd OnlineFoodOrderingSystem
```

**Step 3: Open MySQL Workbench**

Open MySQL Workbench or your preferred MySQL client.

**Step 4: Execute the SQL File**

Open `final code.sql` and execute the SQL script to create and populate the database.

**Step 5: Verify the Database**

Run queries to explore the tables and retrieve the required information.

## 📁 Project Structure

```text
OnlineFoodOrderingSystem/
│
├── Cover Image.png
├── Data flow 2.png
├── Use Case Diagram.png
├── er diagram.png
├── final code.sql
└── README.md
```

## 📚 Concepts Demonstrated

- Relational Database Design
- Entity Relationship Modelling
- Database Normalization
- Primary and Foreign Keys
- SQL Joins
- Subqueries
- Aggregate Functions
- Stored Procedures
- Indexing
- Data Manipulation and Retrieval

## 🚀 Learning Outcomes

Through this project, I gained practical experience in:

- Designing and implementing relational databases.
- Understanding relationships between multiple database entities.
- Writing SQL queries for real-world business scenarios.
- Managing structured data using MySQL.
- Applying DBMS concepts to solve practical problems.
- Understanding the importance of data consistency and query optimization.

## 👨‍💻 Author

**Pintu Kumar**

B.Tech | Electrical & Electronics Engineering  
National Institute of Technology, Warangal

- GitHub: [Pintu-KumarNITW](https://github.com/Pintu-KumarNITW)

---

<p align="center">
  ⭐ If you find this project useful, consider giving it a star!
</p>
