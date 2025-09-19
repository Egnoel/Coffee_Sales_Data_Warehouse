

CREATE DATABASE coffeShopSales
GO

USE coffeShopSales
GO

CREATE SCHEMA coffeStg
GO

DROP TABLE IF EXISTS coffeStg.sales
GO

CREATE TABLE coffeStg.sales
(
date DATE,
datetime DATETIME,
cash_type NVARCHAR(10),
card NVARCHAR(20),
money DECIMAL(10,2),
coffee_name NVARCHAR(50)
)
GO

SELECT *
FROM coffeStg.sales
GO

CREATE SCHEMA coffeWh
GO

-- Staging (dados brutos)
CREATE TABLE coffeWh.stg_sales (
    raw_date       DATE,
    raw_datetime   DATETIME,
    payment_type   VARCHAR(50),
    value          DECIMAL(10,2),
    coffee_name    VARCHAR(100)
)
GO

-- Dimensões
CREATE TABLE coffeWh.DimDate (
    date_id INT IDENTITY PRIMARY KEY,
    full_date DATE,
    year INT,
    month INT,
    month_name VARCHAR(20),
    day INT,
    day_of_week INT,
    day_name VARCHAR(20),
    is_weekend BIT
)
GO

SELECT *
FROM coffeWh.DimDate
GO

CREATE TABLE coffeWh.DimTime (
    time_id INT IDENTITY PRIMARY KEY,
    hour INT,
    minute INT,
    period VARCHAR(20)
)
GO

ALTER TABLE coffeWh.DimTime
ADD full_datetime DATETIME
GO

SELECT *
FROM coffeWh.DimTime
GO

CREATE TABLE coffeWh.DimPaymentType (
    payment_id INT IDENTITY PRIMARY KEY,
    payment_type VARCHAR(50),
    category VARCHAR(20)
)
GO

SELECT *
FROM coffeWh.DimPaymentType
GO

CREATE TABLE coffeWh.DimCoffee (
    coffee_id INT IDENTITY PRIMARY KEY,
    coffee_name VARCHAR(100),
    category VARCHAR(50),
    size VARCHAR(20),
    price_listed DECIMAL(10,2)
)
GO

SELECT *
FROM coffeWh.DimCoffee
GO

-- Fato
CREATE TABLE coffeWh.FactSales (
    sale_id INT IDENTITY PRIMARY KEY,
    date_id INT FOREIGN KEY REFERENCES coffeWh.DimDate(date_id),
    time_id INT FOREIGN KEY REFERENCES coffeWh.DimTime(time_id),
    coffee_id INT FOREIGN KEY REFERENCES coffeWh.DimCoffee(coffee_id),
    payment_id INT FOREIGN KEY REFERENCES coffeWh.DimPaymentType(payment_id),
    quantity INT DEFAULT 1,
    value DECIMAL(10,2)
)
GO

SELECT *
FROM coffeWh.FactSales
GO


CREATE TABLE coffeWh.DimDayOfWeek (
    day_of_week_id INT PRIMARY KEY,   -- número (1 a 7)
    day_name VARCHAR(20)              -- nome do dia
)
GO

INSERT INTO coffeWh.DimDayOfWeek (day_of_week_id, day_name)
VALUES 
(1, 'Sunday'),
(2, 'Monday'),
(3, 'Tuesday'),
(4, 'Wednesday'),
(5, 'Thursday'),
(6, 'Friday'),
(7, 'Saturday')
GO

SELECT *
FROM coffeWh.DimDayOfWeek
GO

CREATE TABLE coffeWh.DimMonth (
    month_id INT PRIMARY KEY,   -- número (1 a 12)
    month_name VARCHAR(20)      -- nome do mês
)
GO

INSERT INTO coffeWh.DimMonth (month_id, month_name)
VALUES 
(1, 'January'),
(2, 'February'),
(3, 'March'),
(4, 'April'),
(5, 'May'),
(6, 'June'),
(7, 'July'),
(8, 'August'),
(9, 'September'),
(10, 'October'),
(11, 'November'),
(12, 'December')
GO

SELECT *
FROM coffeWh.DimMonth
GO