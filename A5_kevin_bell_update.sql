-- 1A
INSERT INTO Products (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued)
VALUES ('New Product 1', 1, 1, '10 boxes x 20 bags', 18, 39, 0, 10, 0),
       ('New Product 2', 1, 1, '24 - 12 oz bottles', 19, 17, 40, 25, 0);

-- 1B
INSERT INTO Orders (CustomerID, EmployeeID, OrderDate, ShipVia, Freight)
VALUES ('VINET', 5, GETDATE(), 3, 32.38),
       ('TOMSP', 6, GETDATE(), 1, 11.61),
       ('HANAR', 4, GETDATE(), 2, 65.83),
       ('VICTE', 3, GETDATE(), 2, 41.34);

INSERT INTO [Order Details] (OrderID, ProductID, UnitPrice, Quantity, Discount)
VALUES ((SELECT MAX(OrderID) FROM Orders), 78, 18, 10, 0),
       ((SELECT MAX(OrderID) - 1 FROM Orders), 78, 18, 20, 0),
       ((SELECT MAX(OrderID) - 2 FROM Orders), 79, 19, 30, 0),
       ((SELECT MAX(OrderID) - 3 FROM Orders), 79, 19, 40, 0);

-- 2
UPDATE [Order Details]
SET Discount = Discount + 0.1
WHERE UnitPrice * Quantity > 20;

-- 3A
DELETE FROM [Order Details]
WHERE ProductID IN (
    SELECT ProductID
    FROM Products
    WHERE ProductName IN ('New Product 1', 'New Product 2')
);

DELETE FROM Orders
WHERE OrderID NOT IN (
    SELECT DISTINCT OrderID
    FROM [Order Details]
);

-- 3B
DELETE FROM Products
WHERE ProductName IN ('New Product 1', 'New Product 2');

-- 4
-- Step 1: Delete the old assignments of the employees from the Eastern region
DELETE FROM EmployeeTerritories
WHERE EmployeeID IN (
    SELECT et.EmployeeID 
    FROM EmployeeTerritories et
    INNER JOIN Territories t ON et.TerritoryID = t.TerritoryID
    WHERE t.RegionID = 1
);

-- Step 2: Assign the employees to the territories in the Western region
INSERT INTO EmployeeTerritories (EmployeeID, TerritoryID)
SELECT e.EmployeeID, t.TerritoryID
FROM (
    SELECT EmployeeID, ROW_NUMBER() OVER (ORDER BY EmployeeID) AS RowNum
    FROM Employees
    WHERE EmployeeID IN (
        SELECT et.EmployeeID 
        FROM EmployeeTerritories et
        INNER JOIN Territories t ON et.TerritoryID = t.TerritoryID
        WHERE t.RegionID = 1
    )
) e
INNER JOIN (
    SELECT TerritoryID, ROW_NUMBER() OVER (ORDER BY TerritoryID) AS RowNum
    FROM Territories
    WHERE RegionID = 2
) t ON e.RowNum = t.RowNum;


