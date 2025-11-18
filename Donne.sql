SELECT id, first_name, last_name 
FROM Employee 
WHERE team_id IS NULL;


SELECT  employee.id, employee.first_name, employee.last_name
FROM employee
LEFT JOIN leave ON leave.employee_id = employee.id ;
WHERE leave.employee_id IS NULL;



SELECT 
    Leave.id,
    Leave.start_date,
    Leave.end_date,
    Employee.first_name,
    Employee.last_name,
    Team.name
FROM Employee
INNER JOIN Leave ON Employee.id = Employee_Leave.employee_id
LEFT JOIN Team ON Employee.team_id = Team.id;


SELECT 
contract_type,
COUNT(*) AS totale_employee
FROM employee
GROUP BY contract_type;


SELECT COUNT(*)
FROM employee 
INNER JOIN leave ON leave.employee_id = employee.id
WHERE leave.start_date < now()
AND leave.end_date >= now();


SELECT employee.id, employee.last_name, employee.first_name, team.name
FROM employee
LEFT JOIN team on employee.team_id = team.id
INNER JOIN leave on leave.employee_id = employee.id
WHERE leave.start_date < now()
AND leave.end_date >= now();
