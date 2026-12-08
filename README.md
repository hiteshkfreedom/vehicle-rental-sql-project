# 🚗 Vehicle Rental Management System (MySQL)

An end-to-end relational database and SQL analytics project built in **MySQL Workbench** to manage fleet inventory, customer bookings, rental billing, payment tracking, and vehicle maintenance.

---

## 📌 Project Overview
This project models real-world vehicle rental operations across 5 normalized tables populated with 100+ records. It solves day-to-day operational and executive reporting needs using **60+ SQL queries** spanning schema design, data integrity testing, multi-table joins, subqueries, window functions, and database views.

---

## 🗂️ Database Schema (`vehicle_rental_db`)

| Table Name | Description | Key Constraints |
| :--- | :--- | :--- |
| **`Customers`** | Stores customer contact details and license records | `PRIMARY KEY`, `UNIQUE` (Email, License No), `NOT NULL` |
| **`Vehicles`** | Tracks fleet details, daily rates, and availability status | `PRIMARY KEY`, `UNIQUE` (Vehicle No), `CHECK` (Rate >= 0, Status) |
| **`Rentals`** | Records bookings, rental/return dates, and trip duration | `PRIMARY KEY`, `FOREIGN KEY`s, `CHECK` (Return >= Rental Date) |
| **`Payments`** | Logs transactions, payment methods (UPI, Card, Cash), and amounts | `PRIMARY KEY`, `FOREIGN KEY`, `CHECK` (Amount >= 0, Method) |
| **`Maintenance`** | Tracks service history, repair descriptions, and maintenance costs | `PRIMARY KEY`, `FOREIGN KEY`, `CHECK` (Cost >= 0, Status) |

---

## 🛠️ SQL Concepts & Skills Demonstrated
* **DDL & Data Integrity:** `CREATE DATABASE`, `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `DEFAULT`, and `CHECK` constraints.
* **DML Operations:** Bulk `INSERT` statements, conditional `UPDATE`s, and referential integrity testing with `DELETE`.
* **Filtering & Aggregations:** `WHERE`, `LIKE`, `BETWEEN`, `ORDER BY`, `GROUP BY`, `HAVING`, `COUNT()`, `SUM()`, `AVG()`, `MIN()`, and `MAX()`.
* **Joins & Subqueries:** `INNER JOIN`, multi-table joins, `LEFT JOIN` (identifying inactive customers/vehicles), and correlated/nested subqueries.
* **Window Functions:** `RANK()`, `DENSE_RANK()`, `ROW_NUMBER()`, `LAG()`, `LEAD()`, `PARTITION BY`, and running totals with `SUM() OVER()`.
* **Database Views:** Created reusable reporting views (`Available_Vehicles`, `Customer_Rental_Report`, `Vehicle_Maintenance_Report`, `Customer_Spending_Report`).
* **Business Intelligence & KPIs:** Budget-based vehicle search, revenue discrepancy audits, high-maintenance fleet alerts, and executive summary reports.

---

## 🚀 How to Run This Project
1. Download the [`vehicle_rental_db.sql`](./vehicle_rental_db.sql) file from this repository (click the file and select **Download raw file**).
2. Open **MySQL Workbench** and connect to your local MySQL server.
3. Open the downloaded `.sql` file (**File > Open SQL Script**).
4. Execute Sections **1 through 14** to build the database, populate all tables, and generate views.
5. *(Optional)* Run individual queries in Sections **15 and 16** to observe `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, and `CHECK` constraint validations.
