CREATE TABLE Customers (
    CustomerID SERIAL PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    State VARCHAR(50),
    JoinDate DATE
);

CREATE TABLE Cars (
    CarID SERIAL PRIMARY KEY,
    Model VARCHAR(100),
    Brand VARCHAR(50),
    Year INT,
    Price NUMERIC(10,2),
    Color VARCHAR(30),
    InventoryCount INT
);

CREATE TABLE Salespersons (
    SalespersonID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Department VARCHAR(50),
    HireDate DATE
);

CREATE TABLE Sales (
    SaleID SERIAL PRIMARY KEY,
    CustomerID INT REFERENCES Customers(CustomerID),
    CarID INT REFERENCES Cars(CarID),
    SaleDate DATE,
    SalePrice NUMERIC(10,2),
    SalespersonID INT REFERENCES Salespersons(SalespersonID)
);

CREATE TABLE ServiceRecords (
    RecordID SERIAL PRIMARY KEY,
    CarID INT REFERENCES Cars(CarID),
    ServiceDate DATE,
    ServiceType VARCHAR(50),
    Cost NUMERIC(10,2),
    TechnicianID INT 
);

INSERT INTO Customers (CustomerName, City, State, JoinDate) VALUES
('Alice Johnson', 'New York', 'NY', '2021-01-15'),
('Bob Smith', 'Los Angeles', 'CA', '2020-07-20'),
('Charlie Brown', 'Chicago', 'IL', '2019-11-05'),
('Diana Prince', 'Houston', 'TX', '2022-02-12'),
('Evan Davis', 'Phoenix', 'AZ', '2023-04-08'),
('Fiona Green', 'Philadelphia', 'PA', '2021-08-25');

INSERT INTO Cars (Model, Brand, Year, Price, Color, InventoryCount) VALUES
('Model S', 'Tesla', 2022, 79999.99, 'Red', 5),
('Model 3', 'Tesla', 2023, 39999.99, 'White', 8),
('Model X', 'Tesla', 2021, 89999.99, 'Black', 3),
('Model Y', 'Tesla', 2022, 49999.99, 'Blue', 6),
('Cybertruck', 'Tesla', 2023, 69999.99, 'Silver', 2),
('Roadster', 'Tesla', 2023, 200000.00, 'Red', 1),
('Civic', 'Honda', 2021, 22000.00, 'Black', 10),
('Accord', 'Honda', 2022, 28000.00, 'White', 7),
('CR-V', 'Honda', 2020, 25000.00, 'Blue', 9),
('Pilot', 'Honda', 2019, 32000.00, 'Red', 4),
('Fit', 'Honda', 2021, 16000.00, 'Green', 5),
('Insight', 'Honda', 2022, 23000.00, 'Silver', 6),
('Corolla', 'Toyota', 2022, 21000.00, 'White', 12),
('Camry', 'Toyota', 2021, 25000.00, 'Black', 10),
('RAV4', 'Toyota', 2023, 27000.00, 'Red', 8);

INSERT INTO Salespersons (Name, Department, HireDate) VALUES
('John Doe', 'Sales', '2018-05-12'),
('Jane Smith', 'Sales', '2019-07-01'),
('Mark Johnson', 'Sales', '2020-09-15'),
('Lucy Brown', 'Sales', '2021-11-23');

INSERT INTO Sales (CustomerID, CarID, SaleDate, SalePrice, SalespersonID) VALUES
(1, 1, '2023-01-10', 79000, 1),
(2, 2, '2023-01-15', 39500, 1),
(3, 3, '2023-02-20', 88500, 2),
(4, 4, '2023-03-05', 49000, 3),
(5, 5, '2023-03-18', 69500, 4),
(6, 6, '2023-04-10', 195000, 1),
(1, 7, '2023-05-11', 21500, 2),
(2, 7, '2023-05-15', 22000, 2),
(3, 7, '2023-05-20', 22000, 3),
(4, 7, '2023-05-25', 22500, 3),
(5, 7, '2023-05-30', 21500, 3),
(6, 7, '2023-06-01', 21000, 4),
(1, 7, '2023-06-05', 22000, 4),
(2, 7, '2023-06-10', 21500, 1),
(3, 7, '2023-06-15', 21800, 1),
(4, 7, '2023-06-20', 22000, 2),
(5, 7, '2023-06-25', 21000, 2),
(6, 8, '2023-06-30', 28000, 3),
(1, 9, '2023-07-05', 25500, 4),
(2, 10, '2023-07-10', 31000, 1),
(3, 11, '2023-07-15', 16500, 1),
(4, 12, '2023-07-20', 22500, 2),
(5, 13, '2023-07-25', 21500, 3),
(6, 14, '2023-07-30', 24500, 3),
(1, 15, '2023-08-05', 26500, 4);

INSERT INTO ServiceRecords (CarID, ServiceDate, ServiceType, Cost, TechnicianID) VALUES
(1, '2023-02-15', 'Oil Change', 150, 101),
(2, '2023-02-18', 'Tire Rotation', 120, 102),
(3, '2023-03-01', 'Brake Replacement', 700, 103),
(4, '2023-03-10', 'Battery Replacement', 600, 101),
(5, '2023-03-20', 'Oil Change', 130, 104),
(6, '2023-04-05', 'Transmission Repair', 1200, 105),
(7, '2023-04-15', 'Oil Change', 140, 101),
(8, '2023-04-25', 'Tire Rotation', 110, 102),
(9, '2023-05-05', 'Brake Replacement', 800, 103),
(10, '2023-05-15', 'Battery Replacement', 650, 104),
(11, '2023-05-25', 'Oil Change', 135, 101),
(12, '2023-06-05', 'Transmission Repair', 1100, 105);

SELECT COUNT(*) AS TotalCustomers FROM Customers;

SELECT AVG(SalePrice) AS AvgSalePrice FROM Sales;

SELECT MAX(SalePrice) AS MaxSalePrice FROM Sales;

SELECT SUM(InventoryCount) AS TotalInventory FROM Cars;

SELECT MIN(SaleDate) AS EarliestSale, MAX(SaleDate) AS MostRecentSale FROM Sales;

SELECT Brand, COUNT(DISTINCT Model) AS ModelCount FROM Cars GROUP BY Brand;

SELECT SalespersonID, SUM(SalePrice) AS TotalSales FROM Sales GROUP BY SalespersonID;

SELECT Cars.Model, AVG(Sales.SalePrice) AS AvgSalePrice
FROM Sales
JOIN Cars ON Sales.CarID = Cars.CarID
GROUP BY Cars.Model;

SELECT ServiceType, AVG(Cost) AS AvgServiceCost FROM ServiceRecords GROUP BY ServiceType;

SELECT Brand, Color, COUNT(*) AS CarCount FROM Cars GROUP BY Brand, Color;

SELECT Brand, COUNT(DISTINCT Model) AS ModelCount FROM Cars GROUP BY Brand HAVING COUNT(DISTINCT Model) > 5;

SELECT Cars.Model, COUNT(*) AS SalesCount FROM Sales JOIN Cars ON Sales.CarID = Cars.CarID GROUP BY Cars.Model HAVING COUNT(*) > 10;

SELECT SalespersonID, AVG(SalePrice) AS AvgSalePrice FROM Sales GROUP BY SalespersonID HAVING AVG(SalePrice) > 50000;

SELECT TO_CHAR(SaleDate, 'YYYY-MM') AS SaleMonth, COUNT(*) AS SalesCount FROM Sales GROUP BY SaleMonth HAVING COUNT(*) > 20;

SELECT ServiceType, AVG(Cost) AS AvgCost FROM ServiceRecords GROUP BY ServiceType HAVING AVG(Cost) > 500;
