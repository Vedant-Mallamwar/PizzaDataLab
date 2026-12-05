# 🍕 Pizza Sales Analysis using SQL

## 📌 Project Overview

This project focuses on analyzing pizza sales data using SQL. The main purpose of this project is to practice SQL queries and understand sales performance through data analysis.

In this project, different SQL queries are used to analyze pizza orders, revenue, pizza categories, sizes, and sales trends. The project includes basic, intermediate, and advanced-level SQL questions.

## 🎯 Objectives

- Analyze pizza sales data using SQL.
- Understand the structure of relational databases.
- Retrieve and filter records using SQL queries.
- Calculate total orders, revenue, and sales.
- Identify popular pizza categories and sizes.
- Analyze daily and monthly sales trends.
- Improve practical knowledge of SQL.

## 🛠️ Technologies Used

- MySQL
- MySQL Workbench
- SQL
- GitHub

## 📂 Project Structure

```text
Pizza-Sales-Analysis-SQL/
│
├── pizza_db.sql
├── Pizza_Sales_Analysis_Questions.pdf
└── README.md
```

## ⚙️ Installation and Setup

### 1. Download the Repository

Download or clone this repository from GitHub.

```bash
git clone <repository-url>
```

### 2. Open MySQL Workbench

Open MySQL Workbench and connect to your MySQL server.

### 3. Import the Database

- Open the `pizza_db.sql` file.
- Execute the SQL script.
- Check whether the database and tables are created successfully.

### 4. Select the Database

```sql
use pizza_db;
```

### 5. Start Solving Questions

Open the questions PDF and solve the SQL questions step by step.

## 📊 Data Analysis Questions

This project covers three levels of SQL questions:

### Basic Level
- Retrieve and filter pizza sales records.
- Calculate total orders and revenue.
- Find the most popular pizza categories.
- Analyze pizza sizes and quantities.

### Intermediate Level
- Analyze sales using aggregate functions.
- Group sales by different categories.
- Calculate average order values.
- Identify top-selling pizzas.

### Advanced Level
- Analyze revenue contribution.
- Calculate cumulative revenue.
- Find top-performing pizzas.
- Analyze sales trends using advanced SQL queries.

## 💻 Sample SQL Queries

### 1. Display All Records

```sql
select * from orders;
```

### 2. Count Total Orders

```sql
select count(*) as total_orders
from orders;
```

### 3. Find Total Revenue

```sql
select round(sum(p.price * od.quantity), 2) as total_revenue
from order_details od
join pizzas p
on od.pizza_id = p.pizza_id;
```

## 📈 Key Learning Outcomes

- Learned how to work with relational databases.
- Improved knowledge of SQL commands.
- Practiced joins, aggregate functions, and subqueries.
- Understood how to analyze sales data.
- Gained practical experience in solving SQL problems.
- Learned how to organize and manage projects using GitHub.

## 👨‍💻 Author

**Vedant Mallamwar**

- GitHub: [Vedant-Mallamwar](https://github.com/Vedant-Mallamwar)

## 📄 License

This project is created for educational and learning purposes.
