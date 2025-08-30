--- 1.
SELECT om.CustomerID,cu.FullName AS CustomerName,
    COUNT(DISTINCT c.CategoryID) AS CategoryCount
FROM orders_master om
JOIN products p ON om.ProductID = p.ProductID
JOIN productsubcategories sc ON p.SubCategoryID = sc.SubCategoryID
JOIN productcategories c ON sc.CategoryID = c.CategoryID
JOIN customers cu ON om.CustomerID = cu.CustomerID
GROUP BY om.CustomerID, cu.FullName
HAVING COUNT(DISTINCT c.CategoryID) >= 2;
--- 2.
SELECT v.VendorID, v.VendorName,
       SUM(om.UnitPrice * om.OrderQty * (1 - om.UnitPriceDiscount)) AS TotalRevenue
FROM orders_master om
JOIN products p ON om.ProductID = p.ProductID
JOIN vendorproduct vp ON p.ProductID = vp.ProductID
JOIN vendors v ON vp.VendorID = v.VendorID
GROUP BY v.VendorID, v.VendorName
ORDER BY TotalRevenue DESC;
--- 3.
SELECT e.EmployeeID, COUNT(DISTINCT om.SalesOrderID) AS OrdersHandled
FROM employees e
JOIN orders o ON e.EmployeeID = o.EmployeeID
JOIN orders_master om ON o.SalesOrderID = om.SalesOrderID
GROUP BY e.EmployeeID
HAVING COUNT(DISTINCT om.SalesOrderID) >= 5
   AND MAX(om.UnitPrice * om.OrderQty * (1 - om.UnitPriceDiscount)) <= 10000;
--- 4.
SELECT p.ProductID, p.ProductName, COUNT(*) AS OrderCount
FROM orders_master om
JOIN products p ON om.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY OrderCount DESC
LIMIT 1;
--- 5
SELECT DISTINCT c.CustomerID, c.FullName
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN Products p ON o.ProductID = p.ProductID
JOIN ProductSubCategories ps ON p.SubCategoryID = ps.SubCategoryID
JOIN ProductCategories pc ON ps.CategoryID = pc.CategoryID
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders o2
    JOIN Products p2 ON o2.ProductID = p2.ProductID
    JOIN ProductSubCategories ps2 ON p2.SubCategoryID = ps2.SubCategoryID
    JOIN ProductCategories pc2 ON ps2.CategoryID = pc2.CategoryID
    WHERE o2.CustomerID = c.CustomerID AND pc2.CategoryName = 'Accessories'
);
-- 6
SELECT v.VendorID, v.VendorName
FROM vendors v
JOIN products p ON v.VendorID = VendorID
GROUP BY v.VendorID, v.VendorName
HAVING COUNT(DISTINCT p.SubCategoryID) > 1;
--- 7.
SELECT e.EmployeeID, 
       AVG(om.UnitPrice * om.OrderQty * (1 - om.UnitPriceDiscount)) AS AvgSubtotal
FROM employees e
JOIN orders o ON e.EmployeeID = o.EmployeeID
JOIN orders_master om ON o.SalesOrderID = om.SalesOrderID
GROUP BY e.EmployeeID
HAVING AvgSubtotal > 5000;
--- 8.
SELECT om.CustomerID,
SUM(om.UnitPrice * om.OrderQty * (1 - om.UnitPriceDiscount)) AS TotalAmount
FROM orders_master om
GROUP BY om.CustomerID
HAVING COUNT(DISTINCT om.SalesOrderID) = 1 AND TotalAmount > 20000;
--- 9.
SELECT p.ProductID, p.ProductName
FROM products p
LEFT JOIN orders o ON p.ProductID = o.ProductID
WHERE o.ProductID IS NULL;
--- 10.
SELECT c.CustomerID, c.FullName, COUNT(o.SalesOrderID) AS TotalOrders
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FullName
HAVING COUNT(o.SalesOrderID) = (
    SELECT MAX(OrderCount)
    FROM (
        SELECT COUNT(SalesOrderID) AS OrderCount
        FROM Orders
        GROUP BY CustomerID
    ) AS SubQuery
);
---- 11.
SELECT p.ProductID, p.ProductName
FROM Products p
LEFT JOIN Orders_Master om ON p.ProductID = om.ProductID
WHERE om.ProductID IS NULL;
--- 12
SELECT DISTINCT VendorID, VendorName AS VN
FROM Vendors
WHERE VendorID IN (
    SELECT vp.VendorID
    FROM vendorproduct vp
    JOIN Products p ON vp.ProductID = p.ProductID
    JOIN ProductSubCategories psc ON p.SubCategoryID = psc.SubCategoryID
    JOIN ProductCategories cat ON psc.CategoryID = cat.CategoryID
    WHERE cat.CategoryName = 'Bikes'
)
AND VendorID NOT IN (
    SELECT vp.VendorID
    FROM Vendorproduct vp
    JOIN Products p ON vp.ProductID = p.ProductID
    JOIN ProductSubCategories psc ON p.SubCategoryID = psc.SubCategoryID
    JOIN ProductCategories cat ON psc.CategoryID = cat.CategoryID
    WHERE cat.CategoryName = 'Clothing'
);

---- 13.
SELECT e.EmployeeID, COUNT(DISTINCT o.CustomerID) AS UniqueCustomers
FROM employees e
JOIN orders o ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeID
HAVING UniqueCustomers > 10;

--- 14
SELECT ProductID, ProductName, ListPrice, StandardCost,
       (ListPrice - StandardCost) AS ProfitMargin
FROM products
ORDER BY ProfitMargin DESC
LIMIT 1;

--- 15
SELECT DISTINCT c.CustomerID, c.FullName
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.EmployeeID IS NULL;

--- 16
CREATE TABLE SalesFact (
  SeqNo INT AUTO_INCREMENT PRIMARY KEY,
  SalesOrderID TEXT,
  OrderDate DATE,
  OrderQty TEXT,
  UnitPrice TEXT,
  UnitPriceDiscount TEXT,
  ShipDate TEXT,
  DueDate TEXT,
  CustomerID TEXT,
  CustomerName TEXT,
  ProductID TEXT,
  ProductName TEXT,
  ModelName TEXT,
  MakeFlag TEXT,
  StandardCost TEXT,
  ListPrice TEXT,
  CategoryName TEXT,
  SubCategoryName TEXT,
  VendorID TEXT,
  VendorName TEXT,
  VendorAccountNumber TEXT,
  VendorCreditRating TEXT,
  VendorActiveFlag TEXT,
  DayType TEXT,
  Day TEXT,
  DayShort TEXT,
  Quarter TEXT,
  QuarterYear TEXT,
  Month TEXT,
  MonthName TEXT,
  MonthYear TEXT,
  Week TEXT,
  WeekName TEXT,
  Year TEXT
);
INSERT INTO SalesFact (
  SalesOrderID,
  OrderDate,
  OrderQty,
  UnitPrice,
  UnitPriceDiscount,
  ShipDate,
  DueDate,
  CustomerID,
  CustomerName,
  ProductID,
  ProductName,
  ModelName,
  MakeFlag,
  StandardCost,
  ListPrice,
  CategoryName,
  SubCategoryName,
  VendorID,
  VendorName,
  VendorAccountNumber,
  VendorCreditRating,
  VendorActiveFlag,
  DayType,
  Day,
  DayShort,
  Quarter,
  QuarterYear,
  Month,
  MonthName,
  MonthYear,
  Week,
  WeekName,
  Year
)
SELECT
  om.SalesOrderID,
  STR_TO_DATE(om.OrderDate, '%m/%d/%Y'),
  om.OrderQty,
  om.UnitPrice,
  om.UnitPriceDiscount,
  om.ShipDate,
  om.DueDate,
  c.CustomerID,
  c.FullName,
  p.ProductID,
  p.ProductName,
  p.ModelName,
  p.MakeFlag,
  p.StandardCost,
  p.ListPrice,
  pc.CategoryName,
  psc.SubCategoryName,
  v.VendorID,
  v.VendorName,
  v.AccountNumber,
  v.CreditRating,
  v.ActiveFlag,
  IF(WEEKDAY(STR_TO_DATE(om.OrderDate, '%m/%d/%Y')) IN (5,6), 'Weekend', 'Weekday'),
  DAYNAME(STR_TO_DATE(om.OrderDate, '%m/%d/%Y')),
  DATE_FORMAT(STR_TO_DATE(om.OrderDate, '%m/%d/%Y'), '%a'),
  CONCAT('Qtr ', QUARTER(STR_TO_DATE(om.OrderDate, '%m/%d/%Y'))),
  CONCAT(YEAR(STR_TO_DATE(om.OrderDate, '%m/%d/%Y')), '-Q', QUARTER(STR_TO_DATE(om.OrderDate, '%m/%d/%Y'))),
  MONTH(STR_TO_DATE(om.OrderDate, '%m/%d/%Y')),
  DATE_FORMAT(STR_TO_DATE(om.OrderDate, '%m/%d/%Y'), '%b-%Y'),
  DATE_FORMAT(STR_TO_DATE(om.OrderDate, '%m/%d/%Y'), '%Y-%m'),
  WEEK(STR_TO_DATE(om.OrderDate, '%m/%d/%Y')),
  CONCAT('Wk-', WEEK(STR_TO_DATE(om.OrderDate, '%m/%d/%Y'))),
  YEAR(STR_TO_DATE(om.OrderDate, '%m/%d/%Y'))
FROM orders_master om
JOIN customers c ON om.CustomerID = c.CustomerID
JOIN products p ON om.ProductID = p.ProductID
JOIN productsubcategories psc ON p.SubCategoryID = psc.SubCategoryID
JOIN productcategories pc ON psc.CategoryID = pc.CategoryID
JOIN vendorproduct vp ON p.ProductID = vp.ProductID
JOIN vendors v ON vp.VendorID = v.VendorID;

select * from SalesFact;
