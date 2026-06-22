USE BUSINESS_OPERATION_ANALYSIS;

/*--- =============================
02. CHECK NULL VALUES 
--- =============================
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
		OR ProductID IS NULL
        OR OrderID is null
        OR QUANTITY is null;

/* CHECKING NULL VALUES FOR ORDERS  TABLE */

SELECT * FROM ORDERS  WHERE ORDERID  is NULL
					    OR CUSTOMERID IS NULL
                        OR ORDERDATE IS NULL;

/* CHECKING NULL VALUES FOR PRODUCTS TABLE */

SELECT * FROM PRODUCTS WHERE PRODUCTID is NULL
                          OR PRICE IS NULL;



                   
                          
                          
                          
                          
                          


                             
                             
                             
                           
                              