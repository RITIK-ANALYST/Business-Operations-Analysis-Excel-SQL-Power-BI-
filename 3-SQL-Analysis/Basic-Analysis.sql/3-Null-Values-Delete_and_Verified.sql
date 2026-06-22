USE BUSINESS_OPERATION_ANALYSIS;

/* =====================================================
           DELETE  NULL ROWS - EMPLOYEES
   ===================================================== */

DELETE FROM Employees
WHERE EmployeeID IS NULL
  AND EmployeeName IS NULL
  AND DepartmentID IS NULL
  AND Salary IS NULL;


/* =====================================================
   DELETE NULL ROWS - DEPARTMENTS
   ===================================================== */

DELETE FROM Departments
WHERE DepartmentID IS NULL
  AND DepartmentName IS NULL;


/* =====================================================
   DELETE  NULL ROWS - CUSTOMERS
   ===================================================== */

DELETE FROM Customers
WHERE CustomerID IS NULL
  AND CustomerName IS NULL;


/* =====================================================
   DELETE  NULL ROWS - PRODUCTS
   ===================================================== */

DELETE FROM Products
WHERE ProductID IS NULL
  AND ProductName IS NULL
  AND Price IS NULL;


/* =====================================================
   DELETE  NULL ROWS - ORDERS
   ===================================================== */

DELETE FROM Orders
WHERE OrderID IS NULL
  AND CustomerID IS NULL;


/* =====================================================
   DELETE  NULL ROWS - ORDERDETAILS
   ===================================================== */

DELETE FROM OrderDetails
WHERE OrderDetailID IS NULL
  AND OrderID IS NULL
  AND ProductID IS NULL;
  
  /*
--- ================================================================================================================
								02. VERIFICATION AFTER REMOVING NULL VALUES 
--- ================================================================================================================
*/
/* CHECKING NULL VALUES FOR EMPLOYEES TABLE */

SELECT * FROM EMPLOYEES WHERE employeeid is NULL 
                              OR EMPLOYEENAME IS NULL 
                              OR DEPARTMENTID IS NULL 
							  OR SALARY IS NULL;
                              
/* CHECKING NULL VALUES FOR CUSTOMERS TABLE */
                              
SELECT * FROM CUSTOMERS  WHERE CUSTOMERID is NULL
							OR CUSTOMERNAME IS NULL  ;

/* CHECKING NULL VALUES FOR DEPARTMENTS TABLE */

SELECT * FROM DEPARTMENTS WHERE DEPARTMENTID is NULL 
                             OR DEPARTMENTNAME IS NULL;

/* CHECKING NULL VALUES FOR ORDERDETAILS TABLE */

Select *  FROM OrderDetails
	    where OrderDetailID IS NULL
		AND ProductID IS NULL
        AND OrderID is null
        AND QUANTITY is null;

/* CHECKING NULL VALUES FOR ORDERS  TABLE */

SELECT * FROM ORDERS  WHERE ORDERID  is NULL
					    OR CUSTOMERID IS NULL
                        OR ORDERDATE IS NULL;

/* CHECKING NULL VALUES FOR PRODUCTS TABLE */

SELECT * FROM PRODUCTS WHERE PRODUCTID is NULL
                          OR PRICE IS NULL;



                   
                          
                          
                          
                          
                          


                             
                             
                             
                           
                              