USE BUSINESS_OPERATION_ANALYSIS;

/* =====================================================
                  DUPLICATE CHECK
   ===================================================== */

/* ---------- EMPLOYEES ---------- */
SELECT employeeid, COUNT(*) AS duplicate_count
FROM employees
GROUP BY employeeid
HAVING COUNT(*) > 1;

/* ---------- CUSTOMERS ---------- */
SELECT customerid, COUNT(*) AS duplicate_count
FROM customers
GROUP BY customerid
HAVING COUNT(*) > 1;

/* ---------- ORDERS ---------- */
SELECT orderid, COUNT(*) AS duplicate_count
FROM orders
GROUP BY orderid
HAVING COUNT(*) > 1;

/* ---------- ORDER DETAILS ---------- */
SELECT orderdetailid, COUNT(*) AS duplicate_count
FROM orderdetails
GROUP BY orderdetailid
HAVING COUNT(*) > 1;

/* ---------- PRODUCTS ---------- */
SELECT productid, COUNT(*) AS duplicate_count
FROM products
GROUP BY productid
HAVING COUNT(*) > 1;

/* ---------- DEPARTMENTS ---------- */
SELECT departmentid, COUNT(*) AS duplicate_count
FROM departments
GROUP BY departmentid
HAVING COUNT(*) > 1;


                              