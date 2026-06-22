USE BUSINESS_OPERATION_ANALYSIS;

/* =====================================================
                 ANALYSIS USING SUB-QUERIES
   ===================================================== */
   
/*--find the employees who earn more than the average salary of all employees--*/

SELECT employeename ,salary from employees 
where salary > (SELECT avg(salary) FROM employees);

/*--find the second highest salary from the employees table using a subquery--*/

SELECT employeename ,max(salary) as SecondHeighestSalary from employees
where salary < (select max(salary) from employees)
GROUP BY employeename;  

/*--find the customer who have placed at least one order--*/    

SELECT customername from customers 
where customerid in (select distinct customerid from orders );

/*--find the employees who have in the same department with John--*/

SELECT employeename , departmentid from employees 
where departmentid  = (select departmentid from 
                        employees where employeename ='employee_12' );
                        
/*--find the customers who have never placed any order--*/  
 
SELECT customername ,customerid from customers 
where customerid not in (select distinct customerid from orders);
 
/*--find the employees whose salary is greater than the maximum salary in the department ID = 3--*/

SELECT employeename , departmentid , salary from employees
where salary > (select max(salary) from employees
                 where departmentid ='D03');
                
/*--find the department that have at least one employee earning more than 50000--*/  

SELECT departmentid , departmentname from  departments d
where exists (select 1 from employees e
                  where e.departmentid = d.departmentid
                  and e.salary >50000);
              
/*---find the employees whose salary is greater than the average salary of their out department---*/

SELECT e.employeename,e.salary,e.departmentid  from employees e
where    e.salary > (select avg(e2.salary) from employees e2
                      where e2.departmentid =e.departmentid) ;     
                      
/*--find the employees who belong to the department with the highest average salary--*/        

SELECT employeename , salary from employees 
where departmentid = (SELECT departmentid from employees
                        group by departmentid 
                        order by avg(salary)desc limit 1)  ;            
                 
/*--Find customers who have placed more than 2 orders--*/                
                
SELECT CustomerID, CustomerName FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM Orders
    GROUP BY CustomerID
    HAVING COUNT(OrderID) > 2
);               



                              