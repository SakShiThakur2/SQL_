/*
Problem: Employees Earning More Than Their Managers

Intuition:
To find employees earning more than their managers, we compare salaries
within the same table using a self join.

Approach:
- Use Employee table as:
  e → employee
  m → manager
- Join on: e.managerId = m.id
- Filter where employee salary > manager salary

Complexity:
Time: O(n)
Space: O(1)
*/

SELECT e.name AS Employee
FROM Employee e
JOIN Employee m
ON e.managerId = m.id
WHERE e.salary > m.salary;
