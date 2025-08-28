-- Creates the database
CREATE DATABASE triggers_example;
GO

-- Changes the context to the newly created database
USE triggers_example;
GO

-- Creates tables
CREATE TABLE Products(
    ProductID INT PRIMARY KEY IDENTITY,
    ProductName VARCHAR(100),
    Price DECIMAL(10, 2)
);
GO

CREATE TABLE ProductLog(
    LogID INT PRIMARY KEY IDENTITY,
    AddedProductID INT,
    Description VARCHAR(200),
    DateTime DATETIME
);
GO

-- Creates the trigger
CREATE TRIGGER trg_LogNewProduct  -- Defines the Trigger name
ON Products                       -- Defines the table where the Trigger acts
AFTER INSERT                      -- Defines the Moment (AFTER) and Event (INSERT)
AS
BEGIN -- Starts the Trigger's action

    INSERT INTO ProductLog (AddedProductID, Description, DateTime)
    SELECT
        ProductID,                  -- Gets the ID from the temporary 'inserted' table
        'New product added',        -- Fixed text for the log
        GETDATE()                   -- SQL Server function that returns the current date and time
    FROM
        inserted;

END; -- Finishes the Trigger's action
GO

-- Checking the empty tables
SELECT * FROM Products;
SELECT * FROM ProductLog;
GO

-- Populates the Products table
INSERT INTO Products (ProductName, Price) VALUES ('Notebook', 3500.00);
INSERT INTO Products (ProductName, Price) VALUES ('Smartphone', 2200.00);
INSERT INTO Products (ProductName, Price) VALUES ('Headphones', 150.00);
GO

-- Checks if the ProductLog table was automatically populated by the trigger
SELECT * FROM Products;
SELECT * FROM ProductLog;
GO