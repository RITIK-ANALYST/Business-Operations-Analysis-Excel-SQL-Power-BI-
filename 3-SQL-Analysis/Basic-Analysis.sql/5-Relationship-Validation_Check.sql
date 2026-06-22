USE BUSINESS_OPERATION_ANALYSIS;

/* =====================================================
           RELATIONSHIP VALIDATION CHECK
   ===================================================== */

/* ---------- EMPLOYEES -> DEPARTMENTS ---------- */
SELECT *
FROM employees e
LEFT JOIN departments d
ON e.departmentid = d.departmentid
WHERE d.departmentid IS NULL;

/* ---------- ORDERS -> CUSTOMERS ---------- */
SELECT *
FROM orders o
LEFT JOIN customers c
ON o.customerid = c.customerid
WHERE c.customerid IS NULL;

/* ---------- ORDERDETAILS -> ORDERS ---------- */
SELECT *
FROM orderdetails od
LEFT JOIN orders o
ON od.orderid = o.orderid
WHERE o.orderid IS NULL;

/* ---------- ORDERDETAILS -> PRODUCTS ---------- */
SELECT *
FROM orderdetails od
LEFT JOIN products p
ON od.productid = p.productid
WHERE p.productid IS NULL;





                              