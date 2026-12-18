# 🍔 FoodApp SQL Analytics

<p align="center">
  <img src="assets/foodapp-banner.png" alt="FoodApp SQL Analytics" width="100%">
</p>

<p align="center">
  <strong>Chandigarh Food Delivery Analytics Database</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql&logoColor=white" alt="MySQL 8.0">
  <img src="https://img.shields.io/badge/Tables-10-orange" alt="10 Tables">
  <img src="https://img.shields.io/badge/Records-8%2C909-brightgreen" alt="8,909 Records">
  <img src="https://img.shields.io/badge/Project-SQL%20Analytics-purple" alt="SQL Analytics">
  <img src="https://img.shields.io/badge/Status-In%20Progress-blue" alt="In Progress">
</p>

---

## 📑 Table of Contents

<p align="center">
  ![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql&logoColor=white)
  ![Tables](https://img.shields.io/badge/Tables-10-orange)
  ![Records](https://img.shields.io/badge/Records-8%2C909-brightgreen)
  ![SQL](https://img.shields.io/badge/Project-SQL%20Analytics-purple)
  ![Status](https://img.shields.io/badge/Status-In%20Progress-blue)
</p>

---

## 📑 Table of Contents

1. [Project Overview](#-project-overview)
2. [Project Highlights](#-project-highlights)
3. [Database at a Glance](#-database-at-a-glance)
4. [Database Schema](#-database-schema)
5. [Entity Relationship Diagram](#-entity-relationship-diagram)
6. [Business Use Cases](#-business-use-cases)
7. [Sample SQL Analytics](#-sample-sql-analytics)
8. [SQL Practice Roadmap](#-sql-practice-roadmap)
9. [Data Quality and Validation](#-data-quality-and-validation)
10. [Technology Stack](#-technology-stack)
11. [Repository Structure](#-repository-structure)
12. [Getting Started](#-getting-started)
13. [Project Objectives](#-project-objectives)
14. [Project Status](#-project-status)
15. [Disclaimer](#-disclaimer)

---

## 🎯 Project Overview

FoodApp is a production-style SQL practice and business analytics project developed using **MySQL 8.0**, based on a fictional Chandigarh food delivery platform.

The project simulates a real-world food delivery ecosystem connecting customers, restaurants, menu items, orders, payments and delivery partners.

It provides a relational database environment for practising SQL, exploring business data, performing analytical queries, validating data quality and solving practical business problems.

Rather than focusing only on isolated SQL exercises, FoodApp uses realistic business scenarios to develop practical database querying, analytical thinking and problem-solving skills.

### Key areas covered

- SQL querying and data manipulation.
- Relational database design and relationships.
- Customer and restaurant analytics.
- Order, revenue and payment analytics.
- Delivery and operational analytics.
- Data validation and quality checks.
- Interview-oriented SQL practice.
- Business problem-solving using SQL.

## ⭐ Project Highlights

| Area | Highlights |
|---|---|
| Database Design | 10 interconnected relational tables |
| Dataset | 8,909 synthetic records |
| SQL Practice | Structured roadmap targeting 250+ questions |
| Business Analytics | Customer, restaurant, order and delivery scenarios |
| Data Quality | Primary key, foreign key and reconciliation checks |
| Documentation | Database setup, ER diagram and SQL practice files |
| Version Control | Git and GitHub |

## 📊 Database at a Glance

| Metric | Details |
|---|---|
| Database Name | FoodApp |
| Database Engine | MySQL 8.0 |
| Business Domain | Food Delivery |
| Geography | Chandigarh, India |
| Number of Tables | 10 |
| Total Records | 8,909 |
| Database Type | Relational |
| Project Category | SQL Analytics |

### Database Record Distribution

| Table | Business Purpose | Records |
|---|---|---:|
| customers | Customer information and profiles | 347 |
| restaurants | Restaurant details and locations | 47 |
| menu_items | Restaurant menus and item details | 386 |
| orders | Customer order transactions | 1,287 |
| order_items | Individual items within orders | 3,852 |
| payments | Payment transactions and statuses | 1,241 |
| delivery_partners | Delivery partner information | 83 |
| deliveries | Delivery assignments and tracking | 1,116 |
| reviews | Customer feedback and ratings | 527 |
| promotions | Promotional campaigns and discounts | 23 |
| **Total** | **10 tables** | **8,909** |

## 🗂️ Database Schema

The FoodApp database follows a relational structure with primary keys, foreign keys, unique constraints and defined relationships between business entities.

### Core entities

- **Customers:** Customer profiles, contact information and locations.
- **Restaurants:** Restaurant details, cuisines, locations and ratings.
- **Menu Items:** Food items, categories, prices and nutritional information.
- **Orders:** Customer orders, order status and financial breakdown.
- **Order Items:** Individual products and quantities within orders.
- **Payments:** Payment methods, transaction amounts and statuses.
- **Delivery Partners:** Delivery personnel and partner information.
- **Deliveries:** Delivery assignments, tracking and delivery performance.
- **Reviews:** Customer ratings and feedback.
- **Promotions:** Promotional codes, discount rules and validity.

## 🏗️ Entity Relationship Diagram

The ER diagram illustrates the database structure, primary keys, foreign keys and relationships between the ten entities.

<p align="center">
  <img src="assets/foodapp-er-diagram.png"
       alt="FoodApp Entity Relationship Diagram"
       width="100%">
</p>

### Key relationships

- One customer can place multiple orders.
- One restaurant can receive multiple orders.
- One restaurant can have multiple menu items.
- One order can contain multiple order items.
- One order can have multiple payment records.
- An order can have an associated delivery.
- Customers can submit reviews.
- Promotions can be associated with orders.

## 💡 Business Use Cases

The database supports realistic business questions across multiple operational and analytical areas.

### 1. Customer Analytics

- Identify active and inactive customers.
- Analyse customer sign-up trends.
- Explore customer distribution across Chandigarh sectors.
- Understand customer ordering behaviour.
- Identify customer activity patterns.

### 2. Restaurant Analytics

- Compare restaurant ratings.
- Analyse cuisine popularity.
- Identify restaurants across different locations.
- Evaluate restaurant delivery coverage.
- Compare restaurant performance.

### 3. Order Analytics

- Analyse order volumes and order statuses.
- Calculate order values and average order amounts.
- Identify cancellation patterns.
- Explore order trends over time.
- Compare order values across restaurants.

### 4. Revenue and Payment Analytics

- Analyse payment methods.
- Calculate transaction amounts.
- Examine successful, pending and failed payments.
- Evaluate promotional discounts.
- Analyse payment transaction patterns.

### 5. Delivery Analytics

- Analyse estimated versus actual delivery times.
- Evaluate delivery partner performance.
- Explore delivery distances.
- Identify operational delays.
- Compare delivery performance.

### 6. Menu Analytics

- Analyse menu item prices.
- Explore food categories and calorie ranges.
- Identify vegetarian menu options.
- Compare menu offerings across restaurants.
- Analyse menu item pricing patterns.

## 💻 Sample SQL Analytics

The following examples demonstrate the type of business questions that can be explored using the FoodApp database.

### 1. Analyse orders by status

```sql
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM foodapp.orders
GROUP BY order_status
ORDER BY total_orders DESC;
```

**Business objective:** Understand the distribution of orders across different order statuses.

### 2. Analyse average restaurant ratings by cuisine

```sql
SELECT
    cuisine,
    ROUND(AVG(average_rating), 2) AS avg_rating
FROM foodapp.restaurants
GROUP BY cuisine
ORDER BY avg_rating DESC;
```

**Business objective:** Compare customer ratings across different restaurant cuisines.

### 3. Identify restaurants within a rating range

```sql
SELECT
    restaurant_id,
    restaurant_name,
    cuisine,
    average_rating
FROM foodapp.restaurants
WHERE average_rating BETWEEN 3.5 AND 4.5;
```

**Business objective:** Identify restaurants within a selected customer-rating range.

### 4. Analyse payments by payment method

```sql
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM foodapp.payments
GROUP BY payment_method
ORDER BY total_amount DESC;
```

**Business objective:** Understand payment method distribution and transaction amounts.

## 🧠 SQL Practice Roadmap

The project includes a structured SQL learning and practice roadmap targeting **250+ SQL questions**.

The exercises use the FoodApp database to practise SQL concepts through realistic business scenarios.

### SQL Learning Progress

| No. | Topic | Questions | Status |
|---|---|---:|---|
| 01 | SELECT, DISTINCT, ORDER BY, LIMIT | 5 | ✅ Completed |
| 02 | WHERE filtering and logical operators | 10 | ✅ Completed |
| 03 | IN and NOT IN | 10 | ✅ Completed |
| 04 | BETWEEN | 10 | ✅ Completed |
| 05 | LIKE and pattern matching | - | 🔜 Upcoming |
| 06 | String functions | - | Planned |
| 07 | Date and time functions | - | Planned |
| 08 | NULL handling | - | Planned |
| 09 | CASE expressions | - | Planned |
| 10 | Aggregate functions | - | Planned |
| 11 | GROUP BY and HAVING | - | Planned |
| 12 | Joins | - | Planned |
| 13 | Subqueries | - | Planned |
| 14 | Common Table Expressions (CTEs) | - | Planned |
| 15 | Window functions | - | Planned |
| 16 | Advanced SQL and optimization | - | Planned |
| 17 | SQL data quality and validation | - | Planned |

### Current Learning Progress

**35 SQL questions completed out of the initial 250-question target.**

Practice solutions are maintained in topic-wise SQL files under:

`SQL/01_SQL_Fundamentals/`

Each completed lesson is reviewed before moving to the next topic.

## 🔍 Data Quality and Validation

Initial database health checks have been performed to verify important structural and data integrity conditions.

### Checks performed

| Validation Area | Check |
|---|---|
| Primary Keys | Primary key availability across tables |
| Foreign Keys | Foreign key relationships |
| Referential Integrity | Orphan customer and order references |
| Order Items | Orphan order item references |
| Menu Items | Orphan restaurant references |
| Financial Validation | Order subtotal reconciliation |
| Total Calculation | Order total calculation validation |
| Quantity Validation | Invalid order item quantities |
| Customer Data | Missing email and phone values |

These checks establish a foundation for further SQL-based data quality and testing exercises.

Additional validation scenarios will be introduced as the project progresses.

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| MySQL 8.0 | Relational database |
| SQL | Querying, filtering and analytics |
| MySQL Workbench | Database management and query execution |
| Git | Version control |
| GitHub | Source code management and project portfolio |

## 📁 Repository Structure

```text
SQL-FoodApp-Analytics/
│
├── DB_Setup/
│   └── FoodApp_Chandigarh_Production_Practice.sql
│
├── SQL/
│   ├── 01_SQL_Fundamentals/
│   │   ├── 01_select_distinct.sql
│   │   ├── 02_where_filtering.sql
│   │   ├── 03_in_not_in.sql
│   │   └── 04_between.sql
│   │
│   └── PROGRESS.md
│
├── assets/
│   ├── foodapp-banner.png
│   └── foodapp-er-diagram.png
│
├── README.md
└── push.sh
```

## 🚀 Getting Started

### Prerequisites

Before setting up the project, ensure that you have:

- MySQL Server 8.0 or later.
- MySQL Workbench or another MySQL client.
- Git installed on your system.

### Step 1: Clone the repository

```bash
git clone https://github.com/wadhwarochak/SQL-FoodApp-Analytics.git
```

### Step 2: Navigate to the project directory

```bash
cd SQL-FoodApp-Analytics
```

### Step 3: Open the database setup script

Locate the following file:

```text
DB_Setup/FoodApp_Chandigarh_Production_Practice.sql
```

### Step 4: Execute the setup script

1. Open MySQL Workbench.
2. Connect to your MySQL server.
3. Open the database setup SQL file.
4. Execute the script.

### Step 5: Select the FoodApp database

```sql
USE FoodApp;
```

### Step 6: Verify database tables

```sql
SHOW TABLES;
```

Expected result: 10 tables.

### Step 7: Verify total records

```sql
SELECT
    (SELECT COUNT(*) FROM customers) +
    (SELECT COUNT(*) FROM restaurants) +
    (SELECT COUNT(*) FROM menu_items) +
    (SELECT COUNT(*) FROM orders) +
    (SELECT COUNT(*) FROM order_items) +
    (SELECT COUNT(*) FROM payments) +
    (SELECT COUNT(*) FROM delivery_partners) +
    (SELECT COUNT(*) FROM deliveries) +
    (SELECT COUNT(*) FROM reviews) +
    (SELECT COUNT(*) FROM promotions) AS total_records;
```

Expected total: **8,909 records**.

## 🎓 Project Objectives

The primary objective is to develop strong practical SQL and analytical skills using a realistic relational database.

Key learning objectives:

- Develop confidence in writing SQL queries.
- Understand relational database design and relationships.
- Solve practical business problems using SQL.
- Strengthen analytical and logical thinking.
- Practise interview-oriented SQL questions.
- Perform database validation and data quality checks.
- Build a demonstrable SQL analytics portfolio project.

## 📌 Project Status

<kbd>Currently in Progress</kbd>

### Completed

- FoodApp relational database creation.
- Ten interconnected database tables.
- Synthetic Chandigarh food delivery dataset.
- Entity Relationship Diagram.
- Initial database health and integrity checks.
- SQL practice roadmap.
- First four SQL practice lessons.
- Thirty-five SQL questions completed.
- GitHub repository and documentation.

### Upcoming

- Complete remaining SQL fundamentals.
- Practise advanced SQL concepts.
- Develop business analytics queries.
- Expand SQL data validation scenarios.
- Build practical analytical use cases.

---

## ⚠️ Disclaimer

FoodApp is a fictional food delivery platform created for SQL learning, database design, analytics and portfolio demonstration purposes.

All customer, restaurant, transaction and delivery records are synthetic and do not represent actual business or personal information.

---

<p align="center">
  **Built with SQL | MySQL 8.0 | FoodApp Analytics**
</p>

<p align="center">
  <i>Learning SQL through realistic business scenarios.</i>
</p>