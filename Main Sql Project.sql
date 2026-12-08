#MY PROJECT
##My Tasks
#Q1)Create a database named vehicle_rental_db.
CREATE DATABASE vehicle_rental_db;
USE vehicle_rental_db;
#Q2)Create the following tables: 
#○ Customers 
#○ Vehicles 
#○ Rentals 
#○ Payments 
#○ Maintenance 
#Q3. Define appropriate data types for all columns. 
#Q4. Define Primary Keys for all tables. 
#Q5. Define Foreign Keys wherever required. 
#Q6. Apply NOT NULL, UNIQUE, DEFAULT and CHECK constraints wherever appropriate. 
#Q7. Insert at least 20 records into each table.

-- =========================================================
-- 1. CUSTOMERS TABLE
-- =========================================================

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(15) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Address VARCHAR(100),
    Driving_License_No VARCHAR(30) NOT NULL UNIQUE
);

-- =========================================================
-- 2. VEHICLES TABLE
-- =========================================================

CREATE TABLE Vehicles (
    Vehicle_ID INT PRIMARY KEY,
    Vehicle_Number VARCHAR(20) NOT NULL UNIQUE,
    Vehicle_Type VARCHAR(30) NOT NULL,
    Brand VARCHAR(50) NOT NULL,
    Model VARCHAR(50) NOT NULL,
    Rental_Rate_Per_Day DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    Availability_Status VARCHAR(20) NOT NULL DEFAULT 'Available',

    CHECK (Rental_Rate_Per_Day >= 0),
    CHECK (Availability_Status IN ('Available', 'Rented', 'Maintenance'))
);

-- =========================================================
-- 3. RENTALS TABLE
-- =========================================================

CREATE TABLE Rentals (
    Rental_ID INT PRIMARY KEY,
    Customer_ID INT NOT NULL,
    Vehicle_ID INT NOT NULL,
    Rental_Date DATE NOT NULL,
    Return_Date DATE NOT NULL,
    Total_Days INT NOT NULL,
    Rental_Status VARCHAR(20) NOT NULL DEFAULT 'Completed',

    CHECK (Total_Days > 0),
    CHECK (Return_Date >= Rental_Date),
    CHECK (Rental_Status IN ('Completed', 'Ongoing', 'Cancelled')),

    FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID),

    FOREIGN KEY (Vehicle_ID)
        REFERENCES Vehicles(Vehicle_ID)
);

-- =========================================================
-- 4. PAYMENTS TABLE
-- =========================================================

CREATE TABLE Payments (
    Payment_ID INT PRIMARY KEY,
    Rental_ID INT NOT NULL,
    Payment_Date DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    Payment_Method VARCHAR(20) NOT NULL,
    Payment_Status VARCHAR(20) NOT NULL DEFAULT 'Paid',

    CHECK (Amount >= 0),
    CHECK (Payment_Method IN ('Cash', 'UPI', 'Card')),
    CHECK (Payment_Status IN ('Paid', 'Pending', 'Failed')),

    FOREIGN KEY (Rental_ID)
        REFERENCES Rentals(Rental_ID)
);

-- =========================================================
-- 5. MAINTENANCE TABLE
-- =========================================================

CREATE TABLE Maintenance (
    Maintenance_ID INT PRIMARY KEY,
    Vehicle_ID INT NOT NULL,
    Maintenance_Date DATE NOT NULL,
    Description VARCHAR(150) NOT NULL,
    Cost DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    Maintenance_Status VARCHAR(20) NOT NULL DEFAULT 'Completed',

    CHECK (Cost >= 0),
    CHECK (Maintenance_Status IN ('Completed', 'Pending')),

    FOREIGN KEY (Vehicle_ID)
        REFERENCES Vehicles(Vehicle_ID)
);

-- =========================================================
-- CHECK TABLES
-- =========================================================
SHOW TABLES;

-- =========================================================
-- INSERT 20 CUSTOMERS
-- =========================================================

INSERT INTO Customers
(Customer_ID, Name, Phone, Email, Address, Driving_License_No)
VALUES
(1, 'Rahul Sharma', '9876543210', 'rahul@gmail.com', 'Bengaluru', 'DL10001'),
(2, 'Priya Patel', '9876543211', 'priya@gmail.com', 'Mysuru', 'DL10002'),
(3, 'Arjun Kumar', '9876543212', 'arjun@gmail.com', 'Chennai', 'DL10003'),
(4, 'Sneha Reddy', '9876543213', 'sneha@gmail.com', 'Hyderabad', 'DL10004'),
(5, 'Vikram Singh', '9876543214', 'vikram@gmail.com', 'Mumbai', 'DL10005'),
(6, 'Ananya Rao', '9876543215', 'ananya@gmail.com', 'Bengaluru', 'DL10006'),
(7, 'Karan Mehta', '9876543216', 'karan@gmail.com', 'Pune', 'DL10007'),
(8, 'Neha Joshi', '9876543217', 'neha@gmail.com', 'Delhi', 'DL10008'),
(9, 'Rohan Das', '9876543218', 'rohan@gmail.com', 'Kolkata', 'DL10009'),
(10, 'Meera Nair', '9876543219', 'meera@gmail.com', 'Kochi', 'DL10010'),
(11, 'Amit Verma', '9876543220', 'amit@gmail.com', 'Jaipur', 'DL10011'),
(12, 'Pooja Shah', '9876543221', 'pooja@gmail.com', 'Ahmedabad', 'DL10012'),
(13, 'Suresh Babu', '9876543222', 'suresh@gmail.com', 'Bengaluru', 'DL10013'),
(14, 'Divya Menon', '9876543223', 'divya@gmail.com', 'Kochi', 'DL10014'),
(15, 'Manish Gupta', '9876543224', 'manish@gmail.com', 'Lucknow', 'DL10015'),
(16, 'Kavya Iyer', '9876543225', 'kavya@gmail.com', 'Chennai', 'DL10016'),
(17, 'Aditya Jain', '9876543226', 'aditya@gmail.com', 'Indore', 'DL10017'),
(18, 'Nisha Kapoor', '9876543227', 'nisha@gmail.com', 'Delhi', 'DL10018'),
(19, 'Naveen Kumar', '9876543228', 'naveen@gmail.com', 'Hyderabad', 'DL10019'),
(20, 'Shreya Roy', '9876543229', 'shreya@gmail.com', 'Kolkata', 'DL10020');

-- =========================================================
-- INSERT 20 VEHICLES
-- =========================================================

INSERT INTO Vehicles
(Vehicle_ID, Vehicle_Number, Vehicle_Type, Brand, Model,
 Rental_Rate_Per_Day, Availability_Status)
VALUES
(1, 'KA01AB1001', 'Car', 'Maruti', 'Swift', 1800, 'Available'),
(2, 'KA01AB1002', 'Car', 'Hyundai', 'Creta', 2800, 'Rented'),
(3, 'KA01AB1003', 'Car', 'Tata', 'Nexon', 2200, 'Available'),
(4, 'KA01AB1004', 'Car', 'Toyota', 'Innova', 3500, 'Available'),
(5, 'KA01AB1005', 'Car', 'Honda', 'City', 2500, 'Maintenance'),
(6, 'KA01AB1006', 'SUV', 'Mahindra', 'XUV700', 3200, 'Available'),
(7, 'KA01AB1007', 'Car', 'Kia', 'Seltos', 2900, 'Rented'),
(8, 'KA01AB1008', 'Car', 'Maruti', 'Baleno', 1700, 'Available'),
(9, 'KA01AB1009', 'SUV', 'Toyota', 'Fortuner', 5000, 'Available'),
(10, 'KA01AB1010', 'Car', 'Hyundai', 'i20', 1600, 'Rented'),
(11, 'KA01AB1011', 'Car', 'Honda', 'Amaze', 1900, 'Available'),
(12, 'KA01AB1012', 'SUV', 'Tata', 'Harrier', 3000, 'Available'),
(13, 'KA01AB1013', 'Car', 'Renault', 'Kwid', 1400, 'Maintenance'),
(14, 'KA01AB1014', 'Car', 'Volkswagen', 'Virtus', 2700, 'Available'),
(15, 'KA01AB1015', 'SUV', 'MG', 'Hector', 3100, 'Rented'),
(16, 'KA01AB1016', 'Car', 'Skoda', 'Slavia', 2600, 'Available'),
(17, 'KA01AB1017', 'Car', 'Maruti', 'Dzire', 1800, 'Available'),
(18, 'KA01AB1018', 'SUV', 'Hyundai', 'Alcazar', 3300, 'Available'),
(19, 'KA01AB1019', 'Car', 'Tata', 'Altroz', 1750, 'Rented'),
(20, 'KA01AB1020', 'SUV', 'Mahindra', 'Scorpio', 3400, 'Available');

-- =========================================================
-- INSERT 20 RENTALS
-- =========================================================

INSERT INTO Rentals
(Rental_ID, Customer_ID, Vehicle_ID, Rental_Date,
 Return_Date, Total_Days, Rental_Status)
VALUES
(1, 1, 2, '2026-01-05', '2026-01-08', 3, 'Completed'),
(2, 2, 4, '2026-01-10', '2026-01-13', 3, 'Completed'),
(3, 3, 1, '2026-01-15', '2026-01-17', 2, 'Completed'),
(4, 4, 7, '2026-01-20', '2026-01-25', 5, 'Completed'),
(5, 5, 5, '2026-02-01', '2026-02-04', 3, 'Completed'),
(6, 6, 9, '2026-02-05', '2026-02-08', 3, 'Completed'),
(7, 7, 10, '2026-02-10', '2026-02-12', 2, 'Completed'),
(8, 8, 3, '2026-02-15', '2026-02-19', 4, 'Completed'),
(9, 9, 15, '2026-02-20', '2026-02-24', 4, 'Completed'),
(10, 10, 6, '2026-03-01', '2026-03-05', 4, 'Completed'),
(11, 11, 8, '2026-03-05', '2026-03-07', 2, 'Completed'),
(12, 12, 12, '2026-03-10', '2026-03-14', 4, 'Completed'),
(13, 13, 14, '2026-03-15', '2026-03-18', 3, 'Completed'),
(14, 14, 17, '2026-03-20', '2026-03-23', 3, 'Completed'),
(15, 15, 18, '2026-04-01', '2026-04-06', 5, 'Completed'),
(16, 16, 16, '2026-04-10', '2026-04-13', 3, 'Completed'),
(17, 17, 19, '2026-04-15', '2026-04-18', 3, 'Completed'),
(18, 18, 20, '2026-04-20', '2026-04-22', 2, 'Completed'),
(19, 19, 11, '2026-05-01', '2026-05-05', 4, 'Completed'),
(20, 20, 13, '2026-05-10', '2026-05-13', 3, 'Completed');

-- =========================================================
-- INSERT 20 PAYMENTS
-- =========================================================

INSERT INTO Payments
(Payment_ID, Rental_ID, Payment_Date, Amount,
 Payment_Method, Payment_Status)
VALUES
(1, 1, '2026-01-05', 8400, 'UPI', 'Paid'),
(2, 2, '2026-01-10', 10500, 'Card', 'Paid'),
(3, 3, '2026-01-15', 3600, 'Cash', 'Paid'),
(4, 4, '2026-01-20', 14500, 'UPI', 'Paid'),
(5, 5, '2026-02-01', 7500, 'Card', 'Paid'),
(6, 6, '2026-02-05', 15000, 'UPI', 'Paid'),
(7, 7, '2026-02-10', 3200, 'Cash', 'Paid'),
(8, 8, '2026-02-15', 8800, 'Card', 'Paid'),
(9, 9, '2026-02-20', 12400, 'UPI', 'Paid'),
(10, 10, '2026-03-01', 12800, 'Card', 'Paid'),
(11, 11, '2026-03-05', 3400, 'Cash', 'Paid'),
(12, 12, '2026-03-10', 12000, 'UPI', 'Paid'),
(13, 13, '2026-03-15', 8100, 'Card', 'Paid'),
(14, 14, '2026-03-20', 5400, 'UPI', 'Paid'),
(15, 15, '2026-04-01', 16500, 'Card', 'Paid'),
(16, 16, '2026-04-10', 7800, 'UPI', 'Paid'),
(17, 17, '2026-04-15', 5250, 'Cash', 'Paid'),
(18, 18, '2026-04-20', 6800, 'Card', 'Paid'),
(19, 19, '2026-05-01', 7600, 'UPI', 'Paid'),
(20, 20, '2026-05-10', 4200, 'Cash', 'Paid');

-- =========================================================
-- INSERT 20 MAINTENANCE RECORDS
-- =========================================================

INSERT INTO Maintenance
(Maintenance_ID, Vehicle_ID, Maintenance_Date,
 Description, Cost, Maintenance_Status)
VALUES
(1, 1, '2026-01-03', 'Engine Oil Change', 2500, 'Completed'),
(2, 2, '2026-01-09', 'Brake Inspection', 4000, 'Completed'),
(3, 3, '2026-01-18', 'Tire Replacement', 12000, 'Completed'),
(4, 4, '2026-01-25', 'General Service', 3500, 'Completed'),
(5, 5, '2026-02-02', 'Engine Repair', 15000, 'Completed'),
(6, 6, '2026-02-10', 'Oil Change', 2800, 'Completed'),
(7, 7, '2026-02-18', 'Brake Repair', 6000, 'Completed'),
(8, 8, '2026-02-25', 'Battery Replacement', 7500, 'Completed'),
(9, 9, '2026-03-02', 'Tire Service', 5000, 'Completed'),
(10, 10, '2026-03-08', 'AC Service', 4500, 'Completed'),
(11, 11, '2026-03-15', 'Oil Change', 2200, 'Completed'),
(12, 12, '2026-03-22', 'General Service', 3800, 'Completed'),
(13, 13, '2026-04-01', 'Engine Repair', 11000, 'Completed'),
(14, 14, '2026-04-08', 'Brake Inspection', 3000, 'Completed'),
(15, 15, '2026-04-15', 'Tire Replacement', 14000, 'Completed'),
(16, 16, '2026-04-22', 'Battery Replacement', 7000, 'Completed'),
(17, 17, '2026-05-01', 'Oil Change', 2300, 'Completed'),
(18, 18, '2026-05-08', 'AC Repair', 6500, 'Completed'),
(19, 19, '2026-05-15', 'General Service', 3600, 'Completed'),
(20, 20, '2026-05-20', 'Brake Repair', 5500, 'Completed');

-- =========================================================
-- VERIFY STEP 1
-- =========================================================
SELECT * FROM Customers;
SELECT * FROM Vehicles;
SELECT * FROM Rentals;
SELECT * FROM Payments;
SELECT * FROM Maintenance;

-- =============================================================================
-- 2) SELECT & WHERE
-- =============================================================================

#Q2.1) Display all customers from Bengaluru.
SELECT *
FROM Customers
WHERE Address = 'Bengaluru';

#Q2.2) Display all available vehicles.
SELECT *
FROM Vehicles
WHERE Availability_Status = 'Available';

#Q2.3) Display all vehicles under maintenance
SELECT *
FROM Vehicles
WHERE Availability_Status = 'Maintenance';

#Q2.4) Display all SUVs
SELECT *
FROM Vehicles
WHERE Vehicle_Type = 'SUV';

#Q2.5) Display all Hyundai vehicles
SELECT *
FROM Vehicles
WHERE Brand = 'Hyundai';

#Q2.6) Display vehicles with rental rate greater than ₹2,500
SELECT *
FROM Vehicles
WHERE Rental_Rate_Per_Day > 2500;

#Q2.7) Display vehicles with rental rate between ₹1,500 and ₹3,000
SELECT *
FROM Vehicles
WHERE Rental_Rate_Per_Day BETWEEN 1500 AND 3000;

#Q2.8) Display customers whose names start with A
SELECT *
FROM Customers
WHERE Name LIKE 'A%';

#Q2.9) Display customers whose email contains gmail
SELECT *
FROM Customers
WHERE Email LIKE '%gmail%';

#Q2.10) Display payments made using UPI
SELECT *
FROM Payments
WHERE Payment_Method = 'UPI';

-- ==============================================================
-- 3) ORDER BY
-- ==============================================================

#Q3.1) Display vehicles from highest rental rate to lowest
SELECT *
FROM Vehicles
ORDER BY Rental_Rate_Per_Day DESC;

#Q3.2) Display vehicles from lowest rental rate to highest
SELECT *
FROM Vehicles
ORDER BY Rental_Rate_Per_Day ASC;

#Q3.3) Display customers alphabetically
SELECT *
FROM Customers
ORDER BY Name ASC;

#Q3.4) Display rentals from newest to oldest
SELECT *
FROM Rentals
ORDER BY Rental_Date DESC;

#Q3.5) Display maintenance records from highest cost to lowest
SELECT *
FROM Maintenance
ORDER BY Cost DESC;

-- =============================================================
-- 4) AGGREGATE FUNCTIONS
-- =============================================================

#Q4.1) Find total number of customers
SELECT COUNT(*) AS Total_Customers
FROM Customers;

#Q4.2) Find total number of vehicles
SELECT COUNT(*) AS Total_Vehicles
FROM Vehicles;

#Q4.3) Find the average rental rate
SELECT AVG(Rental_Rate_Per_Day) AS Average_Rental_Rate
FROM Vehicles;

#Q4.4) Find the highest rental rate
SELECT MAX(Rental_Rate_Per_Day) AS Highest_Rental_Rate
FROM Vehicles;

#Q4.5) Find the lowest rental rate
SELECT MIN(Rental_Rate_Per_Day) AS Lowest_Rental_Rate
FROM Vehicles;

#Q4.6) Find total rental revenue collected
SELECT SUM(Amount) AS Total_Revenue
FROM Payments;

#Q4.7) Find average payment amount
SELECT AVG(Amount) AS Average_Payment
FROM Payments;

#Q4.8) Find total maintenance cost
SELECT SUM(Cost) AS Total_Maintenance_Cost
FROM Maintenance;

#Q4.9) Find the highest payment
SELECT MAX(Amount) AS Highest_Payment
FROM Payments;

#Q4.10) Find the lowest payment
SELECT MIN(Amount) AS Lowest_Payment
FROM Payments;

-- ==========================================================================
-- 5) GROUP BY & HAVING
-- ==========================================================================

#Q5.1) Find number of customers in each city
SELECT Address AS City,
       COUNT(*) AS Number_of_Customers
FROM Customers
GROUP BY Address;

#Q5.2) Find number of vehicles for each brand
SELECT Brand,
       COUNT(*) AS Number_of_Vehicles
FROM Vehicles
GROUP BY Brand;

#Q5.3) Find number of vehicles for each vehicle type
SELECT Vehicle_Type,
       COUNT(*) AS Number_of_Vehicles
FROM Vehicles
GROUP BY Vehicle_Type;

#Q5.4) Find average rental rate for each vehicle type
SELECT Vehicle_Type,
       AVG(Rental_Rate_Per_Day) AS Average_Rental_Rate
FROM Vehicles
GROUP BY Vehicle_Type;

#Q5.5) Find total revenue for each payment method
SELECT Payment_Method,
       SUM(Amount) AS Total_Revenue
FROM Payments
GROUP BY Payment_Method;

#Q5.6) Find number of payments for each payment method
SELECT Payment_Method,
       COUNT(*) AS Number_of_Payments
FROM Payments
GROUP BY Payment_Method;

#Q5.7) Find total maintenance cost for each vehicle
SELECT Vehicle_ID,
       SUM(Cost) AS Total_Maintenance_Cost
FROM Maintenance
GROUP BY Vehicle_ID;

#Q5.8) Find average maintenance cost for each vehicle
SELECT Vehicle_ID,
       AVG(Cost) AS Average_Maintenance_Cost
FROM Maintenance
GROUP BY Vehicle_ID;

#Q5.9) Display brands having more than one vehicle
SELECT Brand,
       COUNT(*) AS Number_of_Vehicles
FROM Vehicles
GROUP BY Brand
HAVING COUNT(*) > 1;

#Q5.10) Display payment methods where total revenue exceeds ₹20,000
SELECT Payment_Method,
       SUM(Amount) AS Total_Revenue
FROM Payments
GROUP BY Payment_Method
HAVING SUM(Amount) > 20000;

-- ===============================================
-- 6) DATE FUNCTIONS
-- ===============================================

#Q6.1) Display the rental date
SELECT Rental_ID,
       Rental_Date
FROM Rentals;

#Q6.2) Extract the year from rental date
SELECT Rental_ID,
       Rental_Date,
       YEAR(Rental_Date) AS Rental_Year
FROM Rentals;

#Q6.3) Extract the month from rental date
SELECT Rental_ID,
       Rental_Date,
       MONTH(Rental_Date) AS Rental_Month
FROM Rentals;

#Q6.4) Find the number of rentals made in each month
SELECT MONTH(Rental_Date) AS Rental_Month,
       COUNT(*) AS Number_of_Rentals
FROM Rentals
GROUP BY MONTH(Rental_Date)
ORDER BY MONTH(Rental_Date);

#Q6.5) Calculate the number of rental days
SELECT Rental_ID,
       Rental_Date,
       Return_Date,
       DATEDIFF(Return_Date, Rental_Date) AS Rental_Days
FROM Rentals;

#Q6.6) Display payment dates in DD-MM-YYYY format
SELECT Payment_ID,
       Payment_Date,
       DATE_FORMAT(Payment_Date, '%d-%m-%Y') AS Formatted_Payment_Date
FROM Payments;

#Q6.7) Find rentals made during a particular month
SELECT *
FROM Rentals
WHERE MONTH(Rental_Date) = 1
  AND YEAR(Rental_Date) = 2026;

#Q6.8) Find rentals made during a particular year
SELECT *
FROM Rentals
WHERE YEAR(Rental_Date) = 2026;

-- ============================================================
-- 7) CALCULATIONS & OPERATORS
-- ============================================================

#Q7.1) Calculate rental cost using: Rental Rate × Total Days
SELECT Rental_ID,
       Vehicle_ID,
       Total_Days,
       (SELECT Rental_Rate_Per_Day
        FROM Vehicles
        WHERE Vehicles.Vehicle_ID = Rentals.Vehicle_ID) AS Rental_Rate,
       (SELECT Rental_Rate_Per_Day
        FROM Vehicles
        WHERE Vehicles.Vehicle_ID = Rentals.Vehicle_ID) * Total_Days AS Rental_Cost
FROM Rentals;

#Q7.2) Calculate estimated monthly revenue: Rental Rate × 30
SELECT Vehicle_ID,
       Brand,
       Model,
       Rental_Rate_Per_Day,
       Rental_Rate_Per_Day * 30 AS Estimated_Monthly_Revenue
FROM Vehicles;

#Q7.3) Display rental amount along with customer details
SELECT c.Customer_ID,
       c.Name,
       c.Phone,
       c.Email,
       r.Rental_ID,
       r.Rental_Date,
       r.Return_Date,
       r.Total_Days,
       v.Rental_Rate_Per_Day,
       v.Rental_Rate_Per_Day * r.Total_Days AS Rental_Amount
FROM Customers c
INNER JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID
INNER JOIN Vehicles v
    ON r.Vehicle_ID = v.Vehicle_ID;

#Q7.4) Compare expected rental amount with actual payment
SELECT r.Rental_ID,
       c.Name AS Customer_Name,
       v.Rental_Rate_Per_Day,
       r.Total_Days,
       v.Rental_Rate_Per_Day * r.Total_Days AS Expected_Rental_Amount,
       p.Amount AS Actual_Payment,
       p.Amount - (v.Rental_Rate_Per_Day * r.Total_Days) AS Difference
FROM Rentals r
INNER JOIN Customers c
    ON r.Customer_ID = c.Customer_ID
INNER JOIN Vehicles v
    ON r.Vehicle_ID = v.Vehicle_ID
INNER JOIN Payments p
    ON r.Rental_ID = p.Rental_ID;

#Q7.5) Find rentals where payment is higher than expected
SELECT r.Rental_ID,
       c.Name AS Customer_Name,
       v.Rental_Rate_Per_Day,
       r.Total_Days,
       v.Rental_Rate_Per_Day * r.Total_Days AS Expected_Rental_Amount,
       p.Amount AS Actual_Payment
FROM Rentals r
INNER JOIN Customers c
    ON r.Customer_ID = c.Customer_ID
INNER JOIN Vehicles v
    ON r.Vehicle_ID = v.Vehicle_ID
INNER JOIN Payments p
    ON r.Rental_ID = p.Rental_ID
WHERE p.Amount > (v.Rental_Rate_Per_Day * r.Total_Days);

#Q7.6) Find rentals where payment is lower than expected
SELECT r.Rental_ID,
       c.Name AS Customer_Name,
       v.Rental_Rate_Per_Day,
       r.Total_Days,
       v.Rental_Rate_Per_Day * r.Total_Days AS Expected_Rental_Amount,
       p.Amount AS Actual_Payment
FROM Rentals r
INNER JOIN Customers c
    ON r.Customer_ID = c.Customer_ID
INNER JOIN Vehicles v
    ON r.Vehicle_ID = v.Vehicle_ID
INNER JOIN Payments p
    ON r.Rental_ID = p.Rental_ID
WHERE p.Amount < (v.Rental_Rate_Per_Day * r.Total_Days);

-- ===============================================================
-- 8) INNER JOIN
-- ===============================================================

#Q8.1) Display customer names with their rental details
SELECT c.Name AS Customer_Name,
       r.Rental_ID,
       r.Vehicle_ID,
       r.Rental_Date,
       r.Return_Date,
       r.Total_Days,
       r.Rental_Status
FROM Customers c
INNER JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID;

#Q8.2) Display customer name and vehicle number
SELECT c.Name AS Customer_Name,
       v.Vehicle_Number
FROM Customers c
INNER JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID
INNER JOIN Vehicles v
    ON r.Vehicle_ID = v.Vehicle_ID;

#Q8.3) Display customer name, vehicle brand and model
SELECT c.Name AS Customer_Name,
       v.Brand,
       v.Model
FROM Customers c
INNER JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID
INNER JOIN Vehicles v
    ON r.Vehicle_ID = v.Vehicle_ID;

#Q8.4) Display rental date and return date with customer information
SELECT c.Customer_ID,
       c.Name AS Customer_Name,
       c.Phone,
       c.Email,
       r.Rental_Date,
       r.Return_Date
FROM Customers c
INNER JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID;

#Q8.5) Display rental details along with payment information
SELECT r.Rental_ID,
       r.Customer_ID,
       r.Vehicle_ID,
       r.Rental_Date,
       r.Return_Date,
       r.Total_Days,
       r.Rental_Status,
       p.Payment_ID,
       p.Payment_Date,
       p.Amount,
       p.Payment_Method,
       p.Payment_Status
FROM Rentals r
INNER JOIN Payments p
    ON r.Rental_ID = p.Rental_ID;

#Q8.6) Display vehicle details along with maintenance information
SELECT v.Vehicle_ID,
       v.Vehicle_Number,
       v.Vehicle_Type,
       v.Brand,
       v.Model,
       v.Rental_Rate_Per_Day,
       m.Maintenance_ID,
       m.Maintenance_Date,
       m.Description,
       m.Cost,
       m.Maintenance_Status
FROM Vehicles v
INNER JOIN Maintenance m
    ON v.Vehicle_ID = m.Vehicle_ID;

-- ====================================================
-- 9) MULTI-TABLE JOIN
-- ====================================================

SELECT c.Name AS Customer_Name,
       c.Phone,
       v.Vehicle_Number,
       v.Brand,
       v.Model,
       r.Rental_Date,
       r.Return_Date,
       r.Total_Days,
       v.Rental_Rate_Per_Day AS Rental_Rate,
       p.Amount AS Payment_Amount,
       p.Payment_Method
FROM Customers c
INNER JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID
INNER JOIN Vehicles v
    ON r.Vehicle_ID = v.Vehicle_ID
INNER JOIN Payments p
    ON r.Rental_ID = p.Rental_ID;

-- ==============================================================
-- 10) LEFT JOIN
-- ==============================================================

#Q10.1) Find customers who have never rented a vehicle
SELECT c.Customer_ID,
       c.Name,
       c.Phone,
       c.Email,
       c.Address
FROM Customers c
LEFT JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID
WHERE r.Rental_ID IS NULL;

#Q10.2) Find vehicles that have never been rented
SELECT v.Vehicle_ID,
       v.Vehicle_Number,
       v.Vehicle_Type,
       v.Brand,
       v.Model
FROM Vehicles v
LEFT JOIN Rentals r
    ON v.Vehicle_ID = r.Vehicle_ID
WHERE r.Rental_ID IS NULL;

#Q10.3) Find vehicles that have never undergone maintenance
SELECT v.Vehicle_ID,
       v.Vehicle_Number,
       v.Vehicle_Type,
       v.Brand,
       v.Model
FROM Vehicles v
LEFT JOIN Maintenance m
    ON v.Vehicle_ID = m.Vehicle_ID
WHERE m.Maintenance_ID IS NULL;

#Q10.4) Display all customers along with their rental count, including customers with zero rentals
SELECT c.Customer_ID,
       c.Name,
       COUNT(r.Rental_ID) AS Rental_Count
FROM Customers c
LEFT JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID
GROUP BY c.Customer_ID, c.Name;

-- ================================================================
-- 11) SUBQUERIES
-- ================================================================

#Q11.1) Find vehicles whose rental rate is above the average rental rate
SELECT *
FROM Vehicles
WHERE Rental_Rate_Per_Day > (
    SELECT AVG(Rental_Rate_Per_Day)
    FROM Vehicles
);

#Q11.2) Find the vehicle with the highest rental rate
SELECT *
FROM Vehicles
WHERE Rental_Rate_Per_Day = (
    SELECT MAX(Rental_Rate_Per_Day)
    FROM Vehicles
);

#Q11.3) Find the customer with the highest payment
SELECT c.*
FROM Customers c
INNER JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID
INNER JOIN Payments p
    ON r.Rental_ID = p.Rental_ID
WHERE p.Amount = (
    SELECT MAX(Amount)
    FROM Payments
);

#Q11.4) Find vehicles whose maintenance cost is above average
SELECT v.Vehicle_ID,
       v.Vehicle_Number,
       v.Brand,
       v.Model,
       m.Cost
FROM Vehicles v
INNER JOIN Maintenance m
    ON v.Vehicle_ID = m.Vehicle_ID
WHERE m.Cost > (
    SELECT AVG(Cost)
    FROM Maintenance
);

#Q11.5) Find customers who have rented at least once
SELECT *
FROM Customers
WHERE Customer_ID IN (
    SELECT Customer_ID
    FROM Rentals
);

#Q11.6) Find vehicles that have never been rented
SELECT *
FROM Vehicles
WHERE Vehicle_ID NOT IN (
    SELECT Vehicle_ID
    FROM Rentals
);

#Q11.7) Find rentals where payment is above average
SELECT r.Rental_ID,
       r.Customer_ID,
       r.Vehicle_ID,
       r.Rental_Date,
       r.Return_Date,
       r.Total_Days,
       p.Amount AS Payment_Amount
FROM Rentals r
INNER JOIN Payments p
    ON r.Rental_ID = p.Rental_ID
WHERE p.Amount > (
    SELECT AVG(Amount)
    FROM Payments
);

-- =============================================================
-- 12) WINDOW FUNCTIONS
-- =============================================================

#Q12.1) Rank vehicles based on rental rate from highest to lowest
SELECT Vehicle_ID,
       Vehicle_Number,
       Brand,
       Model,
       Rental_Rate_Per_Day,
       RANK() OVER (
           ORDER BY Rental_Rate_Per_Day DESC
       ) AS Rental_Rate_Rank
FROM Vehicles;

#Q12.2) Rank customers based on their total spending
SELECT Customer_ID,
       Customer_Name,
       Total_Spending,
       RANK() OVER (
           ORDER BY Total_Spending DESC
       ) AS Spending_Rank
FROM (
    SELECT c.Customer_ID,
           c.Name AS Customer_Name,
           COALESCE(SUM(p.Amount), 0) AS Total_Spending
    FROM Customers c
    LEFT JOIN Rentals r
        ON c.Customer_ID = r.Customer_ID
    LEFT JOIN Payments p
        ON r.Rental_ID = p.Rental_ID
    GROUP BY c.Customer_ID, c.Name
) AS Customer_Spending;

#Q12.3) Assign a unique row number to each rental based on rental date
SELECT Rental_ID,
       Customer_ID,
       Vehicle_ID,
       Rental_Date,
       ROW_NUMBER() OVER (
           ORDER BY Rental_Date
       ) AS Rental_Row_Number
FROM Rentals;

#Q12.4) Find the top 3 highest-priced vehicles using RANK() or DENSE_RANK()
SELECT *
FROM (
    SELECT Vehicle_ID,
           Vehicle_Number,
           Brand,
           Model,
           Rental_Rate_Per_Day,
           DENSE_RANK() OVER (
               ORDER BY Rental_Rate_Per_Day DESC
           ) AS Price_Rank
    FROM Vehicles
) AS Ranked_Vehicles
WHERE Price_Rank <= 3;

#Q12.5) Display each vehicle's rental rate along with the average rental rate of all vehicles
SELECT Vehicle_ID,
       Vehicle_Number,
       Brand,
       Model,
       Rental_Rate_Per_Day,
       AVG(Rental_Rate_Per_Day) OVER () AS Average_Rental_Rate
FROM Vehicles;

#Q12.6) Display each customer's total spending along with the overall average customer spending
SELECT Customer_ID,
       Customer_Name,
       Total_Spending,
       AVG(Total_Spending) OVER () AS Overall_Average_Customer_Spending
FROM (
    SELECT c.Customer_ID,
           c.Name AS Customer_Name,
           COALESCE(SUM(p.Amount), 0) AS Total_Spending
    FROM Customers c
    LEFT JOIN Rentals r
        ON c.Customer_ID = r.Customer_ID
    LEFT JOIN Payments p
        ON r.Rental_ID = p.Rental_ID
    GROUP BY c.Customer_ID, c.Name
) AS Customer_Spending;

#Q12.7) Calculate cumulative rental revenue based on rental date
SELECT r.Rental_ID,
       r.Rental_Date,
       v.Rental_Rate_Per_Day * r.Total_Days AS Rental_Revenue,
       SUM(v.Rental_Rate_Per_Day * r.Total_Days) OVER (
           ORDER BY r.Rental_Date, r.Rental_ID
       ) AS Cumulative_Rental_Revenue
FROM Rentals r
INNER JOIN Vehicles v
    ON r.Vehicle_ID = v.Vehicle_ID;

#Q12.8) Calculate cumulative payment amount for each customer based on payment date
SELECT Payment_ID,
       Customer_ID,
       Payment_Date,
       Amount,
       SUM(Amount) OVER (
           PARTITION BY Customer_ID
           ORDER BY Payment_Date, Payment_ID
       ) AS Cumulative_Payment_Amount
FROM (
    SELECT p.Payment_ID,
           r.Customer_ID,
           p.Payment_Date,
           p.Amount
    FROM Payments p
    INNER JOIN Rentals r
        ON p.Rental_ID = r.Rental_ID
) AS Customer_Payments;

#Q12.9) Display the previous rental date for each customer using LAG()
SELECT Rental_ID,
       Customer_ID,
       Rental_Date,
       LAG(Rental_Date) OVER (
           PARTITION BY Customer_ID
           ORDER BY Rental_Date, Rental_ID
       ) AS Previous_Rental_Date
FROM Rentals;

#Q12.10) Display the next rental date for each customer using LEAD()
SELECT Rental_ID,
       Customer_ID,
       Rental_Date,
       LEAD(Rental_Date) OVER (
           PARTITION BY Customer_ID
           ORDER BY Rental_Date, Rental_ID
       ) AS Next_Rental_Date
FROM Rentals;

#Q12.11) Rank vehicles separately within each vehicle type based on rental rate
SELECT Vehicle_ID,
       Vehicle_Number,
       Vehicle_Type,
       Brand,
       Model,
       Rental_Rate_Per_Day,
       RANK() OVER (
           PARTITION BY Vehicle_Type
           ORDER BY Rental_Rate_Per_Day DESC
       ) AS Type_Rank
FROM Vehicles;

#Q12.12) Rank customers separately based on their city and total spending
SELECT Customer_ID,
       Customer_Name,
       City,
       Total_Spending,
       RANK() OVER (
           PARTITION BY City
           ORDER BY Total_Spending DESC
       ) AS City_Spending_Rank
FROM (
    SELECT c.Customer_ID,
           c.Name AS Customer_Name,
           c.Address AS City,
           COALESCE(SUM(p.Amount), 0) AS Total_Spending
    FROM Customers c
    LEFT JOIN Rentals r
        ON c.Customer_ID = r.Customer_ID
    LEFT JOIN Payments p
        ON r.Rental_ID = p.Rental_ID
    GROUP BY c.Customer_ID, c.Name, c.Address
) AS Customer_Spending;

#Q12.13) Find the highest-revenue vehicle in each vehicle type
SELECT *
FROM (
    SELECT v.Vehicle_ID,
           v.Vehicle_Number,
           v.Vehicle_Type,
           v.Brand,
           v.Model,
           SUM(v.Rental_Rate_Per_Day * r.Total_Days) AS Total_Revenue,
           RANK() OVER (
               PARTITION BY v.Vehicle_Type
               ORDER BY SUM(v.Rental_Rate_Per_Day * r.Total_Days) DESC
           ) AS Revenue_Rank
    FROM Vehicles v
    INNER JOIN Rentals r
        ON v.Vehicle_ID = r.Vehicle_ID
    GROUP BY v.Vehicle_ID,
             v.Vehicle_Number,
             v.Vehicle_Type,
             v.Brand,
             v.Model
) AS Vehicle_Revenue
WHERE Revenue_Rank = 1;

#Q12.14) Find the second-highest rental-rate vehicle in each vehicle category
SELECT *
FROM (
    SELECT Vehicle_ID,
           Vehicle_Number,
           Vehicle_Type,
           Brand,
           Model,
           Rental_Rate_Per_Day,
           DENSE_RANK() OVER (
               PARTITION BY Vehicle_Type
               ORDER BY Rental_Rate_Per_Day DESC
           ) AS Rate_Rank
    FROM Vehicles
) AS Ranked_Vehicles
WHERE Rate_Rank = 2;

#Q12.15) Display each vehicle's rental rate and the difference between its rate and the average rate of its vehicle type
SELECT Vehicle_ID,
       Vehicle_Number,
       Vehicle_Type,
       Brand,
       Model,
       Rental_Rate_Per_Day,
       AVG(Rental_Rate_Per_Day) OVER (
           PARTITION BY Vehicle_Type
       ) AS Average_Type_Rate,
       Rental_Rate_Per_Day - AVG(Rental_Rate_Per_Day) OVER (
           PARTITION BY Vehicle_Type
       ) AS Difference_From_Type_Average
FROM Vehicles;

-- ============================================================
-- 13) VIEWS
-- ============================================================

#Q13.1) Create Available_Vehicles
CREATE VIEW Available_Vehicles AS
SELECT Vehicle_ID,
       Vehicle_Number,
       Vehicle_Type,
       Brand,
       Model,
       Rental_Rate_Per_Day,
       Availability_Status
FROM Vehicles
WHERE Availability_Status = 'Available';

SELECT * FROM Available_Vehicles;

#Q13.2) Create Customer_Rental_Report
CREATE VIEW Customer_Rental_Report AS
SELECT c.Customer_ID,
       c.Name AS Customer_Name,
       c.Phone,
       c.Email,
       r.Rental_ID,
       r.Vehicle_ID,
       r.Rental_Date,
       r.Return_Date,
       r.Total_Days,
       r.Rental_Status
FROM Customers c
INNER JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID;

SELECT * FROM Customer_Rental_Report;

#Q13.3) Create Vehicle_Maintenance_Report
CREATE VIEW Vehicle_Maintenance_Report AS
SELECT v.Vehicle_ID,
       v.Vehicle_Number,
       v.Brand,
       v.Model,
       m.Maintenance_ID,
       m.Maintenance_Date,
       m.Description,
       m.Cost,
       m.Maintenance_Status
FROM Vehicles v
INNER JOIN Maintenance m
    ON v.Vehicle_ID = m.Vehicle_ID;

SELECT * FROM Vehicle_Maintenance_Report;

#Q13.4) Create Customer_Spending_Report
CREATE VIEW Customer_Spending_Report AS
SELECT c.Customer_ID,
       c.Name AS Customer_Name,
       COALESCE(SUM(p.Amount), 0) AS Total_Spending
FROM Customers c
LEFT JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID
LEFT JOIN Payments p
    ON r.Rental_ID = p.Rental_ID
GROUP BY c.Customer_ID, c.Name;

SELECT * FROM Customer_Spending_Report;

-- =====================================
-- 14) UPDATE
-- =====================================

#Q14.1) Update a customer's phone number
UPDATE Customers
SET Phone = '9876500000'
WHERE Customer_ID = 1;

SELECT * FROM Customers WHERE Customer_ID = 1;

#Q14.2) Update a customer's email
UPDATE Customers
SET Email = 'rahul.sharma@gmail.com'
WHERE Customer_ID = 1;

SELECT * FROM Customers WHERE Customer_ID = 1;

#Q14.3) Update a vehicle's rental rate
UPDATE Vehicles
SET Rental_Rate_Per_Day = 2000
WHERE Vehicle_ID = 1;

SELECT * FROM Vehicles WHERE Vehicle_ID = 1;

#Q14.4) Change vehicle status from Available to Rented
UPDATE Vehicles
SET Availability_Status = 'Rented'
WHERE Vehicle_ID = 1
  AND Availability_Status = 'Available';

SELECT Vehicle_ID, Vehicle_Number, Availability_Status
FROM Vehicles WHERE Vehicle_ID = 1;

#Q14.5) Change vehicle status from Rented to Available
UPDATE Vehicles
SET Availability_Status = 'Available'
WHERE Vehicle_ID = 1
  AND Availability_Status = 'Rented';

SELECT Vehicle_ID, Vehicle_Number, Availability_Status
FROM Vehicles WHERE Vehicle_ID = 1;

#Q14.6) Update payment status
UPDATE Payments
SET Payment_Status = 'Paid'
WHERE Payment_ID = 1;

SELECT Payment_ID, Payment_Status
FROM Payments WHERE Payment_ID = 1;

#Q14.7) Update maintenance status
UPDATE Maintenance
SET Maintenance_Status = 'Completed'
WHERE Maintenance_ID = 1;

SELECT Maintenance_ID, Maintenance_Status
FROM Maintenance WHERE Maintenance_ID = 1;

-- =============================================
-- 15) DELETE
-- =============================================

#Q15.1) Delete a customer who has no rental history
SELECT c.Customer_ID,
       c.Name
FROM Customers c
LEFT JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID
WHERE r.Rental_ID IS NULL;

DELETE FROM Customers
WHERE Customer_ID NOT IN (
    SELECT DISTINCT Customer_ID
    FROM Rentals
);
-- Note: 0 rows affected because all 20 customers currently have rental history.

#Q15.2) Attempt to delete a customer who has rental records
DELETE FROM Customers
WHERE Customer_ID = 1;
-- Note: Blocked by Foreign Key constraint (maintains referential integrity).

#Q15.3) Delete an incorrect maintenance record
DELETE FROM Maintenance
WHERE Maintenance_ID = 15;

SELECT * FROM Maintenance;

-- =======================================
-- 16) CONSTRAINTS TESTING & VERIFICATION
-- =======================================

#Q16.1) Test NOT NULL constraint (Attempt to insert customer with NULL Name)
INSERT INTO Customers (Customer_ID, Name, Phone, Email, Address, Driving_License_No)
VALUES (21, NULL, '9999999999', 'test@gmail.com', 'Bengaluru', 'DL10021');

#Q16.2) Test UNIQUE constraint (Attempt to insert duplicate Email)
INSERT INTO Customers (Customer_ID, Name, Phone, Email, Address, Driving_License_No)
VALUES (21, 'Test User', '9999999999', 'priya@gmail.com', 'Bengaluru', 'DL10021');

#Q16.3) Test CHECK constraint on Vehicles (Attempt negative rental rate)
INSERT INTO Vehicles (Vehicle_ID, Vehicle_Number, Vehicle_Type, Brand, Model, Rental_Rate_Per_Day, Availability_Status)
VALUES (21, 'KA01AB1021', 'Car', 'Maruti', 'Alto', -500, 'Available');

#Q16.4) Test CHECK constraint on Rentals (Return_Date earlier than Rental_Date)
INSERT INTO Rentals (Rental_ID, Customer_ID, Vehicle_ID, Rental_Date, Return_Date, Total_Days, Rental_Status)
VALUES (21, 1, 1, '2026-06-10', '2026-06-05', 5, 'Completed');

#Q16.5) Test FOREIGN KEY constraint (Attempt to insert payment for non-existent Rental_ID)
INSERT INTO Payments (Payment_ID, Rental_ID, Payment_Date, Amount, Payment_Method, Payment_Status)
VALUES (21, 999, '2026-06-10', 5000, 'UPI', 'Paid');

#Q16.6) Check table constraints definition
SHOW CREATE TABLE Payments;

-- ==================================
-- 17) REAL-TIME BUSINESS SCENARIOS
-- ==================================

#Scenario 1 — Vehicle Booking
SELECT Vehicle_ID,
       Vehicle_Number,
       Vehicle_Type,
       Brand,
       Model,
       Rental_Rate_Per_Day,
       Availability_Status
FROM Vehicles
WHERE Availability_Status = 'Available'
  AND Rental_Rate_Per_Day < 2500;

#Scenario 2 — Customer History
SELECT c.Customer_ID,
       c.Name AS Customer_Name,
       r.Rental_ID,
       r.Vehicle_ID,
       r.Rental_Date,
       r.Return_Date,
       r.Total_Days,
       r.Rental_Status,
       p.Payment_ID,
       p.Payment_Date,
       p.Amount,
       p.Payment_Method,
       p.Payment_Status
FROM Customers c
INNER JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID
LEFT JOIN Payments p
    ON r.Rental_ID = p.Rental_ID
WHERE c.Customer_ID = 1;

#Scenario 3 — Highest Revenue Vehicle
SELECT v.Vehicle_ID,
       v.Vehicle_Number,
       v.Brand,
       v.Model,
       SUM(v.Rental_Rate_Per_Day * r.Total_Days) AS Total_Revenue
FROM Vehicles v
INNER JOIN Rentals r
    ON v.Vehicle_ID = r.Vehicle_ID
GROUP BY v.Vehicle_ID,
         v.Vehicle_Number,
         v.Brand,
         v.Model
ORDER BY Total_Revenue DESC
LIMIT 1;

#Scenario 4 — High Maintenance Vehicles
SELECT v.Vehicle_ID,
       v.Vehicle_Number,
       v.Brand,
       v.Model,
       SUM(m.Cost) AS Total_Maintenance_Cost
FROM Vehicles v
INNER JOIN Maintenance m
    ON v.Vehicle_ID = m.Vehicle_ID
GROUP BY v.Vehicle_ID,
         v.Vehicle_Number,
         v.Brand,
         v.Model
HAVING SUM(m.Cost) > 10000
ORDER BY Total_Maintenance_Cost DESC;

#Scenario 5 — Repeat Customers
SELECT c.Customer_ID,
       c.Name AS Customer_Name,
       COUNT(r.Rental_ID) AS Total_Rentals
FROM Customers c
INNER JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID
GROUP BY c.Customer_ID,
         c.Name
HAVING COUNT(r.Rental_ID) > 1
ORDER BY Total_Rentals DESC;

#Scenario 6 — Payment Analysis
SELECT Payment_Method,
       SUM(Amount) AS Total_Revenue
FROM Payments
GROUP BY Payment_Method
ORDER BY Total_Revenue DESC;

-- =======================================
-- 18) FINAL MANAGEMENT REPORT
-- =======================================

#Q18.1 — Total Customers
SELECT COUNT(*) AS Total_Customers
FROM Customers;

#Q18.2 — Total Vehicles
SELECT COUNT(*) AS Total_Vehicles
FROM Vehicles;

#Q18.3 — Available Vehicles
SELECT COUNT(*) AS Available_Vehicles
FROM Vehicles
WHERE Availability_Status = 'Available';

#Q18.4 — Rented Vehicles
SELECT COUNT(*) AS Rented_Vehicles
FROM Vehicles
WHERE Availability_Status = 'Rented';

#Q18.5 — Vehicles Under Maintenance
SELECT COUNT(*) AS Vehicles_Under_Maintenance
FROM Vehicles
WHERE Availability_Status = 'Maintenance';

#Q18.6 — Total Revenue
SELECT SUM(Amount) AS Total_Revenue
FROM Payments;

#Q18.7 — Average Rental Amount
SELECT AVG(Amount) AS Average_Rental_Amount
FROM Payments;

#Q18.8 — Total Maintenance Cost
SELECT SUM(Cost) AS Total_Maintenance_Cost
FROM Maintenance;

#Q18.9 — Highest Spending Customer
SELECT c.Customer_ID,
       c.Name AS Customer_Name,
       SUM(p.Amount) AS Total_Spending
FROM Customers c
INNER JOIN Rentals r
    ON c.Customer_ID = r.Customer_ID
INNER JOIN Payments p
    ON r.Rental_ID = p.Rental_ID
GROUP BY c.Customer_ID,
         c.Name
ORDER BY Total_Spending DESC
LIMIT 1;

#Q18.10 — Most Rented Vehicle
SELECT v.Vehicle_ID,
       v.Vehicle_Number,
       v.Brand,
       v.Model,
       COUNT(r.Rental_ID) AS Total_Rentals
FROM Vehicles v
INNER JOIN Rentals r
    ON v.Vehicle_ID = r.Vehicle_ID
GROUP BY v.Vehicle_ID,
         v.Vehicle_Number,
         v.Brand,
         v.Model
ORDER BY Total_Rentals DESC
LIMIT 1;

#Q18.11 — Most Popular Brand
SELECT Brand,
       COUNT(*) AS Total_Vehicles
FROM Vehicles
GROUP BY Brand
ORDER BY Total_Vehicles DESC
LIMIT 1;

#Q18.12 — Vehicle with Highest Maintenance Cost
SELECT v.Vehicle_ID,
       v.Vehicle_Number,
       v.Brand,
       v.Model,
       SUM(m.Cost) AS Total_Maintenance_Cost
FROM Vehicles v
INNER JOIN Maintenance m
    ON v.Vehicle_ID = m.Vehicle_ID
GROUP BY v.Vehicle_ID,
         v.Vehicle_Number,
         v.Brand,
         v.Model
ORDER BY Total_Maintenance_Cost DESC
LIMIT 1;
