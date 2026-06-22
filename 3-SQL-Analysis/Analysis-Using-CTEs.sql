USE BUSINESS_OPERATION_ANALYSIS;

/*================================================
     ANALYSIS USING - CTEs
===================================================*/

/*----- Find customers who placed more than two orders ------*/

WITH CustomerOrders AS (SELECT CustomerID,COUNT(OrderID) AS TotalOrders
    FROM Orders
    GROUP BY CustomerID)
SELECT CustomerID, TotalOrders FROM CustomerOrders
WHERE TotalOrders > 2;


/*--2. Calculate the total number of orders placed by each customer and display the customer name with total orders--*/

WITH CustomerOrders AS (SELECT CustomerID,COUNT(OrderID) AS TotalOrders
    FROM Orders
    GROUP BY CustomerID)
SELECT c.CustomerName,co.TotalOrders FROM Customers c
JOIN CustomerOrders co
ON c.CustomerID = co.CustomerID;
    
    /*--3. Find the customer with the highest number of orders--*/

WITH CustomerOrders AS (SELECT CustomerID,COUNT(OrderID) AS TotalOrders
    FROM Orders
    GROUP BY CustomerID)
SELECT c.CustomerName,co.TotalOrders
FROM CustomerOrders co JOIN Customers c
ON c.CustomerID = co.CustomerID
WHERE co.TotalOrders = (SELECT MAX(TotalOrders)
    FROM CustomerOrders);


/*--4. Calculate the total salary paid in each department--*/

WITH DepartmentSalary AS (SELECT DepartmentID,SUM(Salary) AS TotalSalary
    FROM Employees
    GROUP BY DepartmentID)
SELECT DepartmentID,TotalSalary
 FROM DepartmentSalary;


/*--5. Find employees whose salary is greater than the average salary of all employees--*/

WITH AvgSalary AS (SELECT AVG(Salary) AS AverageSalary FROM Employees)
SELECT e.EmployeeID,e.EmployeeName,e.Salary FROM Employees e
JOIN AvgSalary a
WHERE e.Salary > a.AverageSalary;


/*--6. Using a CTE, find the date with the highest number of orders--*/

WITH DailyOrders AS (SELECT OrderDate,COUNT(OrderID) AS TotalOrders FROM Orders
    GROUP BY OrderDate)
SELECT OrderDate,TotalOrders FROM DailyOrders
WHERE TotalOrders = (
    SELECT MAX(TotalOrders)
    FROM DailyOrders);
    
    
/*--7. Using a CTE, calculate the cumulative number of orders by order date--*/

WITH DailyOrders AS (SELECT OrderDate,COUNT(OrderID) AS TotalOrders FROM Orders
    GROUP BY OrderDate)
SELECT OrderDate,TotalOrders,SUM(TotalOrders) OVER (ORDER BY OrderDate) AS CumulativeOrders
FROM DailyOrders;


/*--8. Using a CTE, find the order dates where the number of orders is above the average daily orders--*/

WITH DailyOrders AS (SELECT OrderDate,COUNT(OrderID) AS TotalOrders FROM Orders
    GROUP BY OrderDate)
SELECT OrderDate,TotalOrders FROM DailyOrders
WHERE TotalOrders > (SELECT AVG(TotalOrders)FROM DailyOrders);






                              