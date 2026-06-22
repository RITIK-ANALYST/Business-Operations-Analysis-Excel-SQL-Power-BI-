USE BUSINESS_OPERATION_ANALYSIS;

/*====================WORKING WITH DEPARTMENT AND SALARY USING WINDOW FUNCTIONS =====================*/

/*--Display EmployeeName, DepartmentID, Salary, and rank employees by salary within each department--*/

SELECT employeename ,departmentid ,salary ,
                      rank() over(partition by departmentid order by salary desc ) as rankno            
					  FROM employees ;
                      
/*--Find the highest-paid employees in each department using a window function.--*/                      
                      
SELECT * from (SELECT employeename ,departmentid ,salary ,
                      rank() over(partition by departmentid order by salary desc) as rankno            
					  FROM employees)t 
                      where rankno=1;                      
        
/*--Display EmployeeName, Salary, and the previous employee's salary based on EmployeeID order.--*/

        
SELECT employeename ,employeeid,salary ,
                      lag(salary) over( order by employeeid) as previous_salary           
					  FROM employees ;
                      
/*--Display EmployeeName, Salary, and the next employee's salary based on EmployeeID order.--*/
 
 SELECT employeename ,employeeid,salary ,
                      lead(salary) over( order by employeeid) as NEXT_salary           
					  FROM employees ;
        
/*--Display EmployeeName, Salary, and a running total of salaries ordered by EmployeeID.--*/
        
SELECT employeename ,salary ,
                      sum(salary) over( order by employeeid) as running_total          
					  FROM employees ;  

/*--Display EmployeeName, DepartmentID, Salary, and the total salary of the employee's department on every row.--*/
                      
SELECT employeename ,salary ,departmentid,
                      sum(salary) over( partition by departmentid) as department_total_salary         
					  FROM employees ;   
                      
/*--Display EmployeeName, DepartmentID, Salary, and the average salary of the employee's department on every row.--*/                      
                      
                      
 SELECT employeename ,salary ,departmentid,
                      avg(salary) over(partition by departmentid) as average_salary          
					  FROM employees ; 
        
        
/*--Display EmployeeName, DepartmentID, Salary, department average salary, and the difference between
 the employee's salary and the department average salary.--*/        
        
SELECT EmployeeName,DepartmentID,Salary,
		                      AVG(Salary) OVER (PARTITION BY DepartmentID) AS DepartmentAverageSalary,
                               Salary - AVG(Salary) OVER (PARTITION BY DepartmentID) AS SalaryDifference FROM Employees;                      


/*--Display CustomerName, OrderID, and the total number of orders placed by that customer on every order row.--*/


SELECT c.customername , o.orderid , 
                            count(*) over(partition by o.customerid) as total_order
                            from customers c join orders o on
                            c.customerid = o.customerid;
 

                           
                              




                              