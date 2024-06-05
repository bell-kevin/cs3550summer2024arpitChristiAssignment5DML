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
