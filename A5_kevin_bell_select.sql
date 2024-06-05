-- 1
SELECT C.CompanyName, C.ContactName
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
JOIN [Order Details] OD ON O.OrderID = OD.OrderID
JOIN Products P ON OD.ProductID = P.ProductID
WHERE P.ProductName IN ('Chai', 'Chang')
ORDER BY C.CompanyName ASC;
