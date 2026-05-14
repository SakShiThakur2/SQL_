/*
Problem: Employees Earning More Than Their Managers

Table: Employee

+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| id          | int     |
| name        | varchar |
| salary      | int     |
| managerId   | int     |
+-------------+---------+

- id is the primary key.
- managerId refers to the id of another employee (manager).

Problem Statement:
Find the employees who earn more than their managers.

Return the result table in any order.

Example:

Input:
Employee table:
+----+-------+--------+-----------+
| id | name  | salary | managerId |
+----+-------+--------+-----------+
| 1  | Joe   | 70000  | 3         |
| 2  | Henry | 80000  | 4         |
| 3  | Sam   | 60000  | NULL      |
| 4  | Max   | 90000  | NULL      |
+----+-------+--------+-----------+

Output:
+----------+
| Employee |
+----------+
| Joe      |
+----------+

Explanation:
Joe earns more than his manager (Sam).

--------------------------------------------------

Intuition:
To compare employee and manager salaries, we use a self join
since both exist in the same table.

Approach:
- Use Employee table as:
  e → employee
  m → manager
- Join on:
  e.managerId = m.id
- Filter:
  e.salary > m.salary

Complexity:
Time: O(n)
Space: O(1)

--------------------------------------------------
*/

SELECT e.name AS Employee
FROM Employee e
JOIN Employee m
ON e.managerId = m.id
WHERE e.salary > m.salary;
