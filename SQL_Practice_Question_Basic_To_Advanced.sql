/*
================================================================================
                                SQL ULTIMATE PRACTICE LAB
================================================================================


1. TABLE: Students
+------------+---------+-------+--------------------+--------+
| Student_ID | Name    | Marks | Email              | City   |
+------------+---------+-------+--------------------+--------+
| 101        | Aman    | 95    | aman@gmail.com     | Agra   |
| 102        | Ishita  | 88    | ishita@yahoo.com   | Delhi  |
| 103        | Karan   | 32    | NULL               | Mumbai |
| 104        | Rahul   | 45    | rahul@gmail.com    | Agra   |
| 105        | Sonia   | 72    | sonia@outlook.com  | Delhi  |
+------------+---------+-------+--------------------+--------+

2. TABLE: Employees
+--------+-------+-------+--------+------------+------------+
| Emp_ID | Name  | Dept  | Salary | Join_Date  | Manager_ID |
+--------+-------+-------+--------+------------+------------+
| 1      | Amit  | IT    | 75000  | 2022-01-10 | NULL       |
| 2      | Neha  | HR    | 45000  | 2021-03-15 | 1          |
| 3      | Sahil | IT    | 65000  | 2023-05-10 | 1          |
| 4      | Rohit | Sales | 30000  | 2020-11-20 | 2          |
| 5      | Sonal | HR    | 52000  | 2022-08-05 | 1          |
+--------+-------+-------+--------+------------+------------+

3. TABLE: Sales
+----------+--------------+-------------+-------+----------+------------+--------+
| Order_ID | Product_Name | Category    | Price | Quantity | Order_Date | City   |
+----------+--------------+-------------+-------+----------+------------+--------+
| 501      | Laptop       | Electronics | 60000 | 1        | 2026-04-10 | Agra   |
| 502      | Mouse        | Electronics | 500   | 4        | 2026-04-12 | Delhi  |
| 503      | Chair        | Furniture   | 4000  | 2        | 2026-04-15 | Agra   |
| 504      | Keyboard     | Electronics | 1200  | 2        | 2026-04-18 | Mumbai |
| 505      | Table        | Furniture   | 8000  | 1        | 2026-04-20 | Delhi  |
+----------+--------------+-------------+-------+----------+------------+--------+

4. TABLE: Courses
+-----------+----------------+------------+-------+
| Course_ID | Course_Name    | Student_ID | Fees  |
+-----------+----------------+------------+-------+
| C1        | Data Analytics | 101        | 5000  |
| C2        | Web Dev        | 102        | 7000  |
| C3        | Data Science   | 103        | 10000 |
| C4        | UI/UX          | 105        | 4000  |
+-----------+----------------+------------+-------+

================================================================================
                          100+ QUESTIONS CHALLENGE
================================================================================
*/

-- [TOPIC 1: BASIC SELECT & FILTERING (1-15)]

# SQL Ultimate Practice Lab — Corrected Answers

-- 1. Sabhi students ki poori details dikhao.
SELECT * FROM Students;

-- 2. Employees ke sirf 'Name' aur 'Salary' columns dikhao.
SELECT Name, Salary FROM Employees;

-- 3. Sales table se unique categories nikaalo.
SELECT DISTINCT Category FROM Sales;

-- 4. IT department ke employees ki list dikhao.
SELECT * FROM Employees WHERE Dept = 'IT';

-- 5. Wo products jinki price 5000 se zyada hai.
SELECT Product_Name FROM Sales WHERE Price > 5000;

-- 6. Students ko unke Marks ke ascending order mein sort karo.
SELECT * FROM Students ORDER BY Marks ASC;

-- 7. Employees jinka naam 'S' se shuru hota hai.
SELECT Name FROM Employees WHERE Name LIKE 'S%';

-- 8. Delhi city ke saare orders ki detail dikhao.
SELECT * FROM Sales WHERE City = 'Delhi';

-- 9. Top 3 highest salary wale employees.
SELECT * FROM Employees ORDER BY Salary DESC LIMIT 3;

-- 10. Wo employees jinhone 2022 mein join kiya.
SELECT * FROM Employees WHERE YEAR(Join_Date) = 2022;

-- 11. Students jinke marks 40 aur 90 ke beech mein hain.
SELECT * FROM Students WHERE Marks BETWEEN 40 AND 90;

-- 12. Employees jo 'IT' ya 'HR' department mein nahi hain.
SELECT * FROM Employees WHERE Dept NOT IN ('IT', 'HR');

-- 13. Sales table se product_name nikaalo jinka price 1000 se kam hai.
SELECT Product_Name FROM Sales WHERE Price < 1000;

-- 14. Students jinka email NULL hai.
SELECT * FROM Students WHERE Email IS NULL;

-- 15. Employees jinki salary 50000 se zyada hai aur Agra mein rehte hain.
-- (Employees table mein City column nahi hai, logically possible nahi)


-- [TOPIC 2: AGGREGATIONS & GROUP BY (16-35)]

-- 16. Total kitne students hain?
SELECT COUNT(*) AS Total_Students FROM Students;

-- 17. Sabhi employees ki total salary ka sum.
SELECT SUM(Salary) AS Total_Salary FROM Employees;

-- 18. Har department ki average salary.
SELECT Dept, AVG(Salary) AS Average_Salary
FROM Employees
GROUP BY Dept;

-- 19. Electronics category mein total kitni quantity sell hui?
SELECT SUM(Quantity) AS Total_Quantity
FROM Sales
WHERE Category = 'Electronics';

-- 20. Har city se kitna total revenue (Price * Quantity) aaya?
SELECT City, SUM(Price * Quantity) AS Total_Revenue
FROM Sales
GROUP BY City;

-- 21. Sabse zyada marks kis student ke hain?
SELECT Name, Marks
FROM Students
ORDER BY Marks DESC
LIMIT 1;

-- 22. Wo department dikhao jahan average salary 50k se zyada hai.
SELECT Dept, AVG(Salary) AS Average_Salary
FROM Employees
GROUP BY Dept
HAVING AVG(Salary) > 50000;

-- 23. Har category mein kitne products hain?
SELECT Category, COUNT(Product_Name) AS Total_Products
FROM Sales
GROUP BY Category;

-- 24. Har department mein minimum salary kya hai?
SELECT Dept, MIN(Salary) AS Minimum_Salary
FROM Employees
GROUP BY Dept;

-- 25. Furniture category ka total revenue calculation.
SELECT SUM(Price * Quantity) AS Total_Revenue
FROM Sales
WHERE Category = 'Furniture';

-- 26. Wo cities jahan 2 se zyada orders place hue.
SELECT City, COUNT(Order_ID) AS Total_Orders
FROM Sales
GROUP BY City
HAVING COUNT(Order_ID) > 2;

-- 27. Sabhi IT employees ki total salary ka sum.
SELECT SUM(Salary) AS Total_Salary
FROM Employees
WHERE Dept = 'IT';

-- 28. Category wise maximum price product.
SELECT Product_Name, Category, Price
FROM Sales s
WHERE Price = (
    SELECT MAX(s2.Price)
    FROM Sales s2
    WHERE s.Category = s2.Category
);

-- 29. Har student ka average marks calculate karo.
SELECT Name, AVG(Marks) AS Average_Marks
FROM Students
GROUP BY Name;

-- 30. Sales table mein har product ki total sales count.
SELECT Product_Name, SUM(Quantity) AS Total_Sales
FROM Sales
GROUP BY Product_Name;

-- 31. Har saal kitne employees ne join kiya?
SELECT YEAR(Join_Date) AS Join_Year,
       COUNT(*) AS Total_Employees
FROM Employees
GROUP BY YEAR(Join_Date);

-- 32. Total fees collected from Courses table.
SELECT SUM(Fees) AS Collected_Fees
FROM Courses;

-- 33. Average product price in 'Electronics'.
SELECT AVG(Price) AS Average_Price
FROM Sales
WHERE Category = 'Electronics';

-- 34. Total items sold in each city.
SELECT City, SUM(Quantity) AS Total_Items
FROM Sales
GROUP BY City;

-- 35. Count of students per city.
SELECT City, COUNT(*) AS Total_Students
FROM Students
GROUP BY City;


-- [TOPIC 3: JOINS (36-50)]

-- 36. Student Name aur unka Course Name dikhaiye.
SELECT s.Name AS Student_Name,
       c.Course_Name
FROM Students s
INNER JOIN Courses c
ON s.Student_ID = c.Student_ID;

-- 37. Saare students dikhao, chahe course liya ho ya nahi.
SELECT s.Name AS Student_Name,
       c.Course_Name
FROM Students s
LEFT JOIN Courses c
ON s.Student_ID = c.Student_ID;

-- 38. Un students ke naam jinhone koi course nahi liya.
SELECT s.Name AS Student_Name
FROM Students s
LEFT JOIN Courses c
ON s.Student_ID = c.Student_ID
WHERE c.Course_Name IS NULL;

-- 39. Har course ka naam aur usme enrolled students ka count.
SELECT c.Course_Name,
       COUNT(s.Student_ID) AS Total_Enrolled_Students
FROM Courses c
LEFT JOIN Students s
ON c.Student_ID = s.Student_ID
GROUP BY c.Course_Name;

-- 40. Employee Name aur unke Manager ka Name.
SELECT e1.Name AS Employee_Name,
       e2.Name AS Manager_Name
FROM Employees e1
JOIN Employees e2
ON e1.Manager_ID = e2.Emp_ID;

-- 41. Student Name, Course Name aur Fees ek saath dikhao.
SELECT s.Name AS Student_Name,
       c.Course_Name,
       c.Fees
FROM Students s
LEFT JOIN Courses c
ON s.Student_ID = c.Student_ID;

-- 42. Un courses ki list jinme 80 se zyada marks wale students hain.
SELECT s.Name AS Student_Name,
       c.Course_Name
FROM Students s
JOIN Courses c
ON s.Student_ID = c.Student_ID
WHERE s.Marks > 80;

-- 43. Har City se total kitni fees collect hui.
SELECT s.City,
       SUM(c.Fees) AS Total_Fees
FROM Students s
LEFT JOIN Courses c
ON s.Student_ID = c.Student_ID
GROUP BY s.City;

44. Top 2 courses based on total enrollment.
SELECT c.Course_Name,
       COUNT(s.Student_ID) AS Total_Enrolled_Students
FROM Courses c
LEFT JOIN Students s
ON c.Student_ID = s.Student_ID
GROUP BY c.Course_Name
ORDER BY Total_Enrolled_Students DESC
LIMIT 2;

-- 45. Employees aur unke Managers ki salary compare karo.
SELECT e1.Name AS Employee_Name,
       e2.Name AS Manager_Name,
       e1.Salary AS Employee_Salary,
       e2.Salary AS Manager_Salary
FROM Employees e1
JOIN Employees e2
ON e1.Manager_ID = e2.Emp_ID;

-- 46. Full Outer Join logic for Students and Courses.
SELECT s.Name AS Student_Name,
       c.Course_Name
FROM Students s
LEFT JOIN Courses c
ON s.Student_ID = c.Student_ID

UNION

SELECT s.Name AS Student_Name,
       c.Course_Name
FROM Students s
RIGHT JOIN Courses c
ON s.Student_ID = c.Student_ID;

-- 47. Un students ke naam dikhao jo 'Agra' se hain aur 'Data Analytics' padh rahe hain.
SELECT s.Name AS Student_Name,
       s.City,
       c.Course_Name
FROM Students s
JOIN Courses c
ON s.Student_ID = c.Student_ID
WHERE s.City = 'Agra'
AND c.Course_Name = 'Data Analytics';

-- 48. Employee Name aur Dept join karke dikhao.
SELECT Name, Dept
FROM Employees;

-- 49. Product name aur order city ek sath dikhao.
SELECT Product_Name, City
FROM Sales;

-- 50. Un students ke email dikhao jinhone Web Dev join kiya hai.
SELECT s.Email
FROM Students s
JOIN Courses c
ON s.Student_ID = c.Student_ID
WHERE c.Course_Name = 'Web Dev';

-- 51. Har manager ke under kitne log kaam karte hain?
SELECT e2.Name AS Manager_Name, COUNT(e1.Emp_ID) AS Reportees_Count
FROM Employees e1
JOIN Employees e2 
ON e1.Manager_ID = e2.Emp_ID
GROUP BY e2.Name;

-- 52. Joins use karke wo product nikaalo jo kisi ne order nahi kiya.
SELECT p.Product_Name
FROM Products p
LEFT JOIN Sales s
ON p.Product_Name = s.Product_Name
WHERE s.Product_Name IS NULL;

-- 53. List of students who paid fees more than 6000.
SELECT * 
FROM Students s 
LEFT JOIN Courses c 
ON s.Student_ID = c.Student_ID
WHERE c.Fees > 6000 ;

-- 54. Compare total sales of each category with student marks (Complex join).
SELECT 
    sa.Category,
    sa.Total_Sales,
    st.Name,
    st.Marks
FROM
(
    SELECT Category,
           SUM(Price * Quantity) AS Total_Sales
    FROM Sales
    GROUP BY Category
) sa
CROSS JOIN Students st;

-- 55. Combine all 4 tables in one select (Master Join).
SELECT *
FROM Students s
LEFT JOIN Courses c
ON s.Student_ID = c.Student_ID
LEFT JOIN Employees e
ON 1 = 1
LEFT JOIN Sales sa
ON 1 = 1;

-- [TOPIC 4: SUBQUERIES (56-70)]
-- 56. Wo employees nikaalo jinki salary average salary se zyada hai.
SELECT * FROM Employees 
WHERE Salary > (SELECT AVG(Salary) AS Average_Salary FROM Employees) ;

-- 57. Second highest marks lane wala student nikaalo.
SELECT Name, Marks
FROM Students
WHERE Marks =
(
    SELECT MAX(Marks)
    FROM Students
    WHERE Marks <
    (
        SELECT MAX(Marks)
        FROM Students
    )
);

-- 58. Find students who score more than the average marks.
SELECT Name FROM Students 
WHERE Marks > (SELECT AVG(Marks) AS Average_Marks FROM Students) ;
-- 59. 3rd highest salary query.
SELECT Name, Salary
FROM Employees
WHERE Salary =
(
    SELECT MAX(Salary)
    FROM Employees
    WHERE Salary <
    (
        SELECT MAX(Salary)
        FROM Employees
        WHERE Salary <
        (
            SELECT MAX(Salary)
            FROM Employees
        )
    )
);
-- 60. EXISTS use karke wo students dikhao jo enrolled hain.
SELECT *
FROM Students s
WHERE EXISTS
(
    SELECT 1
    FROM Courses c
    WHERE s.Student_ID = c.Student_ID
);


-- 61. find product with max sales revenue.
SELECT Product_Name
FROM Sales
GROUP BY Product_Name
ORDER BY SUM(Price * Quantity) DESC
LIMIT 1;

-- 62. Find students who score more than 'Ishita'.
SELECT Name FROM Students WHERE Marks > (SELECT Marks FROM Students WHERE Name = 'Ishita');

-- 63. Employees whose salary is less than the IT dept average.
SELECT Name , Salary FROM Employees WHERE Salary < (SELECT AVG(Salary) AS Avg_Salary FROM Employees WHERE Dept = 'IT' );

-- 64. List students in cities where an order was placed.
SELECT DISTINCT s1.Name, s1.City 
FROM Students s1 
JOIN Sales s2 ON s1.City = s2.City;

-- OR --

SELECT Name, City 
FROM Students 
WHERE City IN (SELECT DISTINCT City FROM Sales);

-- 65. Find the employee with the minimum salary in their respective department.
SELECT Name, Salary, Dept
FROM Employees 
WHERE (Dept, Salary) IN (
    SELECT Dept, MIN(Salary) 
    FROM Employees 
    GROUP BY Dept
);

-- 66. Subquery to fetch student names who are in the same city as 'Amit'.
SELECT Name FROM Students WHERE City IN (SELECT City FROM Employees WHERE Name = 'Amit');

-- 67. Count of employees per department using a subquery in SELECT.
SELECT Name, Dept,
       (SELECT COUNT(*) 
        FROM Employees e2 
        WHERE e2.Dept = e1.Dept) AS Dept_Count
FROM Employees e1;

-- 68. Find products that were never ordered (NOT IN).
SELECT p.Product_Name
FROM Products p
WHERE p.Product_Name NOT IN (
    SELECT Product_Name FROM Sales
);

-- 69. Students who have fees higher than the overall average fees.
SELECT s.Name AS Student_Name , c.Fees AS Course_Fees 
FROM Students s 
LEFT JOIN Courses c 
ON s.Student_ID = c.Student_ID
WHERE c.Fees > (SELECT AVG(Fees) FROM Courses);

-- 70. Names of managers who earn more than 50k.
SELECT e1.Name AS Manager_Name , e1.Salary as Manager_Salary
FROM Employees e1 
JOIN Employees e2
ON e2.Manager_ID = e1.Emp_ID
WHERE e1.Salary > 50000 ;

-- [TOPIC 5: CASE, STRING, & DATE FUNCTIONS (71-85)]
-- 71. CASE: Marks > 80 'A', 60-80 'B', else 'C' grade.
SELECT Name, Marks,
       CASE
           WHEN Marks > 80 THEN 'A'
           WHEN Marks >= 60 THEN 'B'
           ELSE 'C'
       END AS grade
FROM Students;

-- 72. CASE: Salary > 50k 'High', else 'Low'.
SELECT Name , Salary ,
CASE 
    WHEN Salary > 50000 THEN 'High' ELSE 'Low'
    END AS Salary_Level
FROM Employees;

-- 73. Sabhi employees ke naam Upper case mein dikhao.
SELECT UPPER(Name) AS Upper_Name FROM Employees;

-- 74. Names ko reverse order mein display karein.
SELECT REVERSE(Name) AS Reverse_Name FROM Employees ;

-- 75. Extract domain name (@gmail.com) from email column.
SELECT SUBSTRING_INDEX(Email, '@', -1) AS Domain
FROM Students;

-- 76. Replace 'Agra' with 'Taj City' in results.
SELECT Name, 
       REPLACE(City, 'Agra', 'Taj City') AS City
FROM Students;

-- 77. Extract the year from Join_Date.
SELECT YEAR(Join_Date) AS Joining_Year FROM Employees;

-- 78. CONCAT Name and City like 'Aman from Agra'.
SELECT Name , 
CONCAT(Name , 'from' , City)
FROM Students;
-- 79. Handle NULL emails: 'No Email' dikhao jahan NULL hai (COALESCE).
SELECT Name , COALESCE(Email , 'No Email') FROM Students;

-- 80. Length of each product name.
SELECT Product_Name , 
LEN(Product_Name) AS Product_Length
FROM Sales;

/* 
   SQL PRACTICE SET: TOPIC 5 & 6 (QUERIES 81-105)
   Target: SQL Server (T-SQL)
*/

--------------------------------------------------------------
-- [TOPIC 5: STRING, DATE & MATH FUNCTIONS]
--------------------------------------------------------------

-- 81. First 3 characters of each city
SELECT City, LEFT(City, 3) AS City_Short FROM Students;

-- 82. Order_Date ko 'DD-MM-YYYY' format mein dikhao
SELECT Order_ID, FORMAT(Order_Date, 'dd-MM-yyyy') AS Formatted_Order_Date FROM Sales;

-- 83. Calculate total days since each employee joined
SELECT Name, Join_Date, DATEDIFF(DAY, Join_Date, GETDATE()) AS Days_Since_Joined FROM Employees;

-- 84. Names starting with 'A' and ending with 'n'
SELECT Name FROM Students WHERE Name LIKE 'A%n';

-- 85. Check if Join_Date was a weekend or weekday
SELECT Name, Join_Date, 
       CASE 
           WHEN DATEPART(WEEKDAY, Join_Date) IN (1, 7) THEN 'Weekend'
           ELSE 'Weekday'
       END AS Day_Type 
FROM Employees;

--------------------------------------------------------------
-- [TOPIC 6: ADVANCED WINDOW FUNCTIONS & PRO]
--------------------------------------------------------------

-- 86. ROW_NUMBER() over Marks for each student
SELECT Name, Marks, ROW_NUMBER() OVER(ORDER BY Marks DESC) AS Row_Num FROM Students;

-- 87. RANK() employees by salary
SELECT Name, Salary, RANK() OVER(ORDER BY Salary DESC) AS Salary_Rank FROM Employees;

-- 88. DENSE_RANK() employees by salary
SELECT Name, Salary, DENSE_RANK() OVER(ORDER BY Salary DESC) AS Dense_Salary_Rank FROM Employees;

-- 89. Har department mein top 1 highest paid employee nikaalo
SELECT * FROM (
    SELECT Name, Dept, Salary, 
    RANK() OVER(PARTITION BY Dept ORDER BY Salary DESC) AS Dept_Rank
    FROM Employees
) AS SalaryTable WHERE Dept_Rank = 1;

-- 90. LAG() use karke previous order price dikhao
SELECT Order_ID, Product_Name, Price, 
       LAG(Price) OVER(ORDER BY Order_ID) AS Previous_Price 
FROM Sales;

-- 91. LEAD() use karke next student's marks dikhao
SELECT Name, Marks, 
       LEAD(Marks) OVER(ORDER BY Student_ID) AS Next_Student_Marks 
FROM Students;

-- 92. Cumulative sum (Running Total) of sales revenue
SELECT Order_ID, Product_Name, Price, 
       SUM(Price) OVER(ORDER BY Order_ID) AS Running_Total 
FROM Sales;

-- 93. Divide students into 4 performance buckets (NTILE)
SELECT Name, Marks, NTILE(4) OVER(ORDER BY Marks DESC) AS Performance_Bucket FROM Students;

-- 94. CTE (WITH) use karke top earners nikaalo
WITH TopEarners_CTE AS (
    SELECT Name, Salary, Dept FROM Employees WHERE Salary > 50000
)
SELECT * FROM TopEarners_CTE;

-- 95. Duplicate names find karne ki query
SELECT Name, COUNT(*) AS Occurrence FROM Students GROUP BY Name HAVING COUNT(*) > 1;

-- 96. Logic to view duplicates before deleting (Row_Number)
SELECT * FROM (
    SELECT Name, ROW_NUMBER() OVER(PARTITION BY Name ORDER BY Student_ID) AS row_num
    FROM Students
) AS temp WHERE row_num > 1;

-- 97. Identify top 2 sales products per city
SELECT * FROM (
    SELECT City, Product_Name, Price,
           ROW_NUMBER() OVER(PARTITION BY City ORDER BY Price DESC) AS City_Rank
    FROM Sales
) AS temp WHERE City_Rank <= 2;

-- 98. 5th highest salary in the whole company
SELECT DISTINCT Salary FROM Employees 
ORDER BY Salary DESC 
OFFSET 4 ROWS FETCH NEXT 1 ROWS ONLY;

-- 99. Percentage contribution of each product to total revenue
SELECT Product_Name, Price, 
       (Price * 100.0 / SUM(Price) OVER()) AS Revenue_Percentage 
FROM Sales;

-- 100. FINAL MASTER QUERY: Join, Case, and Window Function
SELECT s.Name, s.Marks, e.Dept,
       CASE 
           WHEN s.Marks >= 90 THEN 'Excellent'
           WHEN s.Marks >= 75 THEN 'Good'
           ELSE 'Average'
       END AS Performance_Grade,
       RANK() OVER(ORDER BY s.Marks DESC) AS Global_Rank
FROM Students s
LEFT JOIN Employees e ON s.Name = e.Name;

--------------------------------------------------------------
-- [BONUS: EXPERT LEVEL]
--------------------------------------------------------------

-- 101. Recursive CTE for generating 1 to 10 numbers
WITH NumberSeries AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM NumberSeries WHERE n < 10
)
SELECT n FROM NumberSeries;

-- 102. Find students who took more than 1 course
SELECT Student_ID, COUNT(Course_ID) AS Course_Count 
FROM Courses 
GROUP BY Student_ID 
HAVING COUNT(Course_ID) > 1;

-- 103. Cross Join Dept and Products to see all combinations
SELECT DISTINCT e.Dept, s.Product_Name 
FROM Employees e 
CROSS JOIN Sales s;

-- 104. UNION to list all unique names from Students and Employees
SELECT Name FROM Students
UNION
SELECT Name FROM Employees;

-- 105. Common cities between Students and Sales (INTERSECT)
SELECT City FROM Students
INTERSECT
SELECT City FROM Sales;
