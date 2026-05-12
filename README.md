# SQL_
# 📊 SQL Practice Questions

A complete collection of **SQL practice questions, solutions, and logic-building exercises** designed for **data analytics interview preparation** and real-world problem solving.

---

## 🎯 Objective

This repository is built to:

* Master SQL from **basic to advanced level**
* Practice **interview-based questions**
* Develop strong **problem-solving & query logic**
* Work with **real-world datasets**
* Prepare for roles like:

  * Data Analyst
  * Business Analyst
  * Data Engineer

---

## 🧠 Key Skills Covered

* Data filtering & sorting
* Aggregations & grouping
* Data joining techniques
* Writing optimized queries
* Analytical thinking using SQL
* Handling real datasets

---

## 📚 Topics Included

### 🔹 Basic SQL

* SELECT, DISTINCT
* WHERE, AND, OR
* ORDER BY, LIMIT

### 🔹 Intermediate SQL

* GROUP BY & HAVING
* Aggregate Functions (SUM, COUNT, AVG)
* JOINS (INNER, LEFT, RIGHT)
* Subqueries

### 🔹 Advanced SQL

* Window Functions (ROW_NUMBER, RANK)
* CTE (Common Table Expressions)
* CASE Statements
* Query Optimization Basics

---


## 📌 Example Problems & Solutions

### 🔸 1. Top Users by Total Transaction Amount

```sql
SELECT user_id, SUM(amount) AS total_amount
FROM synthetic_fraud_dataset
GROUP BY user_id
ORDER BY total_amount DESC
LIMIT 10;
```

---

### 🔸 2. Transaction with Highest Total Amount

```sql
SELECT transaction_id, SUM(amount) AS total_amount
FROM synthetic_fraud_dataset
GROUP BY transaction_id
ORDER BY total_amount DESC
LIMIT 1;
```

---

### 🔸 3. Users with Highest Spending (Handling Ties)

```sql
SELECT user_id, SUM(amount) AS total_amount
FROM synthetic_fraud_dataset
GROUP BY user_id
HAVING SUM(amount) = (
    SELECT MAX(total_amt)
    FROM (
        SELECT SUM(amount) AS total_amt
        FROM synthetic_fraud_dataset
        GROUP BY user_id
    ) t
);
```

---

## 🧩 Learning Strategy

* ✔ Start with **basic queries** to build foundation
* ✔ Practice **daily SQL problems**
* ✔ Focus on **understanding logic**, not memorizing
* ✔ Try solving queries in **multiple ways**
* ✔ Analyze real datasets for better understanding

---

## ⚡ Interview Preparation Focus

This repository includes questions frequently asked in:

* SQL technical interviews
* Data analytics case studies
* Real-world business scenarios

---

## 🛠 Tools Used

* SQL (MySQL / PostgreSQL)
* MySQL Workbench
* pgAdmin
* Visual Studio Code

---

## 📈 How to Use This Repo

1. Pick a topic (Basic → Advanced)
2. Try solving queries on your own
3. Compare with provided solutions
4. Optimize your queries
5. Repeat consistently

---






> 💡 *“Practice SQL daily — consistency builds strong logic.”*
