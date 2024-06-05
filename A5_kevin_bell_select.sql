-- 1
SELECT C.CompanyName, C.ContactName
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
JOIN [Order Details] OD ON O.OrderID = OD.OrderID
JOIN Products P ON OD.ProductID = P.ProductID
WHERE P.ProductName IN ('Chai', 'Chang')
ORDER BY C.CompanyName ASC;

-- 2
SELECT C.Country, COUNT(*) AS NumberOfCustomers
FROM Customers C
GROUP BY C.Country;

-- 3
SELECT C.Country, COUNT(*) AS NumberOfCustomers
FROM Customers C
GROUP BY C.Country
HAVING COUNT(*) > 5;

-- 4
SELECT E.FirstName, E.LastName, COUNT(*) AS NumberOfOrders
FROM Employees E
JOIN Orders O ON E.EmployeeID = O.EmployeeID
GROUP BY E.FirstName, E.LastName
HAVING COUNT(*) > 50;

-- 5
SELECT DISTINCT E.FirstName, E.LastName, E.Title, E.Address, E.City, E.PostalCode
FROM Employees E
JOIN EmployeeTerritories ET ON E.EmployeeID = ET.EmployeeID
JOIN Territories T ON ET.TerritoryID = T.TerritoryID
JOIN Region R ON T.RegionID = R.RegionID
WHERE R.RegionDescription = 'Western'
ORDER BY E.FirstName;

-- 6
SELECT DISTINCT P.ProductName
FROM Employees E
JOIN Orders O ON E.EmployeeID = O.EmployeeID
JOIN [Order Details] OD ON O.OrderID = OD.OrderID
JOIN Products P ON OD.ProductID = P.ProductID
JOIN Shippers S ON O.ShipVia = S.ShipperID
WHERE E.LastName LIKE 'L%' AND S.CompanyName = 'Federal Shipping';

-- 7 
SELECT P.ProductName, S.CompanyName
FROM Products P
JOIN Categories C ON P.CategoryID = C.CategoryID
JOIN Suppliers S ON P.SupplierID = S.SupplierID
WHERE C.CategoryName = 'Beverages';

-- 8
SELECT E1.LastName, E1.FirstName
FROM Employees E1
JOIN Employees E2 ON E1.ReportsTo = E2.EmployeeID
WHERE E2.Title = 'Vice President, Sales'
ORDER BY E1.LastName;
