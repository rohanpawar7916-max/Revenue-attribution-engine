DROP TABLE IF EXISTS Sales_Transactions;
DROP TABLE IF EXISTS Customers;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    AccountTier VARCHAR(20) DEFAULT 'Standard',
    RegistrationDate DATE
);

CREATE TABLE Sales_Transactions (
    TransactionID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    City VARCHAR(50) NOT NULL,
    OrderAmount DECIMAL(10, 2) NOT NULL,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Customers (CustomerID, CustomerName, RegistrationDate) VALUES 
(1, 'Amit', '2025-11-01'),
(2, 'Priya', '2025-12-15'),
(3, 'Siddharth', '2026-01-10'),
(4, 'Aditi', '2026-02-05'),
(5, 'Karan', '2026-02-28');

INSERT INTO Sales_Transactions (TransactionID, CustomerID, City, OrderAmount, OrderDate) VALUES 
(101, 1, 'Pune', 5000.00, '2026-01-10'),
(102, 2, 'Mumbai', 12000.00, '2026-01-12'),
(103, 1, 'Pune', 7500.00, '2026-02-15'),
(104, 3, 'Pune', 3000.00, '2026-02-20'),
(105, 4, 'Pune', 15000.00, '2026-03-01'),
(106, 3, 'Pune', 2000.00, '2026-03-05'),
(107, 5, 'Delhi', 11000.00, '2026-03-10');

SELECT 
    C.CustomerName, 
    T.City,
    SUM(T.OrderAmount) AS Total_Revenue
FROM 
    Customers C
INNER JOIN 
    Sales_Transactions T ON C.CustomerID = T.CustomerID
WHERE 
    T.City = 'Pune'
GROUP BY 
    C.CustomerName, 
    T.City
HAVING 
    SUM(T.OrderAmount) > 10000
ORDER BY 
    Total_Revenue DESC;
    