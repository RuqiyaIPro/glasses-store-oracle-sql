SELECT p.ProductID, p.ModelNumber, p.ProductType,
SUM(od.Quantity) AS Units_Ordered
FROM Products p
JOIN Order_Details od ON p.ProductID = od.ProductID
JOIN Orders o ON od.OrderID = o.OrderID
WHERE o.OrderDate >= ADD_MONTHS(SYSDATE, -6)
AND o.OrderDate <= SYSDATE AND o.Status <> 'Cancelled'
GROUP BY p.ProductID, p.ModelNumber, p.ProductType
ORDER BY Units_Ordered DESC
FETCH FIRST 1 ROW WITH TIES;

SELECT EXTRACT(YEAR FROM OrderDate) AS SalesYear,
 EXTRACT(MONTH FROM OrderDate) AS SalesMonth,
 COUNT(*) AS CompletedOrders,
 SUM(TotalAmount) AS TotalSales
FROM Orders
WHERE Status = 'Completed'
AND EXTRACT(YEAR FROM OrderDate) = :Report_Year
GROUP BY EXTRACT(YEAR FROM OrderDate),
 EXTRACT(MONTH FROM OrderDate)
ORDER BY SalesMonth;

SELECT c.CustomerID,
 c.FullName AS CustomerName,
 o.OrderID,
 o.OrderDate,
 o.Status,
 o.TotalAmount
FROM Customer c
JOIN Orders o
 ON c.CustomerID = o.CustomerID
ORDER BY c.CustomerID, o.OrderDate;


SELECT COUNT(*) AS CompletedOrders,
 NVL(SUM(TotalAmount), 0) AS TotalSales,
 NVL(MAX(TotalAmount), 0) AS HighestSale,
 NVL(MIN(TotalAmount), 0) AS LowestSale,
 NVL(AVG(TotalAmount), 0) AS AverageSale
FROM Orders
WHERE Status = 'Completed'
AND EXTRACT(YEAR FROM OrderDate) = :Report_Year
AND EXTRACT(MONTH FROM OrderDate) = :Report_Month;

SELECT FullName,
 JobTitle,
 PhoneNumber
FROM Employees
ORDER BY EmployeeID;