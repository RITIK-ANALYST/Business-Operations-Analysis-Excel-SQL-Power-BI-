USE BUSINESS_OPERATION_ANALYSIS;

/* =====================================================
                 ANALYSIS USING JOINS
   ===================================================== */
   
/* ---01 Get the employee name department name and salary of all employees who earn are more than 50000 ---*/
    
    SELECT e.employeename , d.departmentname , e.salary 
    from employees e join departments d on
    e.departmentid = d.departmentid
    where salary > 50000;
    
/* ---02 write a SQL Query to display the department name and the total number of employees in each department, 
including the department that has zero employees ---*/

SELECT departmentname ,count(e.employeeid) as no_of_employee from departments d
left join employees e
on d.departmentid = e.departmentid
group by d.departmentname;

/*---03  write a SQL Query to display the employee name department name and salary of the highest paid employee
 in each department ---*/

SELECT e.employeename , d.departmentname , e.salary 
FROM employees e JOIN departments d
on e.departmentid = d.departmentid
where e.salary = (select max(e2.salary) from employees e2
                  where e2.departmentid = e.departmentid);
                  
/* ----04 write a SQL Query to display the employment department name and the salary of employee who earn more
 than the average salry of their own department  ---*/  
                
SELECT e.employeename , d.departmentname , e.salary 
FROM employees e JOIN departments d
on e.departmentid = d.departmentid
where e.salary > (select avg(e2.salary) from employees e2
                  where e2.departmentid = e.departmentid)
                  order by d.departmentname;
                  
 /*--- 05 write a SQL Query to display customer name, order ID ,product name and total price ( quantity * price) ----*/
 
 SELECT c.customername ,o.orderid , od.quantity ,p.price , (od.quantity * p.price) as total_revenue
 from customers c join  orders o
 on c.customerid = o.customerid 
 JOIN orderdetails od 
 on od.orderid = o.orderid
 join products p 
 on p.productid = od.productid;
 
 /*-- 06 write an SQL Query to display the customername , quantity order  and the total spent by the customers  --*/

SELECT c.customername ,sum( od.quantity ) , sum(od.quantity * p.price) as total_spent
 from customers c join orders o on c.customerid = o.customerid
 JOIN orderdetails od on od.orderid = o.orderid
 JOIN products p on p.productid = od.productid
 GROUP BY c.customername ;
 
 /*--07 write an sql query to find the top three highest revenue product based on the total sales--*/
 
 SELECT p.productname , sum(od.quantity * p.price) as total_sales
 from customers c join orders o on c.customerid = o.customerid
 JOIN orderdetails od on od.orderid = o.orderid
 JOIN products p on p.productid = od.productid
 GROUP BY  p.productname
 ORDER BY  total_spent DESC limit 3;
 
 /*--08 write a sql query to display customer name and the total quantity purchase but only for customer 
 who have purchased more than 5 overall items--*/
 
 SELECT c.customername ,sum(od.quantity)as total_quantity from customers c
 join orders o on c.customerid = o.customerid 
 JOIN orderdetails od on od.orderid = o.orderid
  group by c.customername
  having sum(od.quantity)> 5 ;
  
  
  /*---09 Display all the product and the number of time each product was ordered including product that was never ordered---*/
  
  SELECT p.productname , count(od.orderid)  as TimesOrdered 
  FROM  products p LEFT JOIN orderdetails od on 
  p.productid = od.productid
  GROUP BY p.productname;
    
    /*--10 select customer ID and customer name who have never placed any order--*/
    
SELECT c.customerid , c.customername from customers c 
left  join orders o on c.customerid = o.customerid 
where o.orderid is null;
   


                              