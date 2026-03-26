-- Q1: get 3 employees who have the 2nd highest salary

SELECT *
FROM employee
WHERE salary = (
    SELECT salary
    FROM employee
    GROUP BY salary
    ORDER BY salary DESC
    LIMIT 1 OFFSET 1
)
LIMIT 3;


-- Q2: find 2nd highest salary using subquery

SELECT MAX(salary) AS second_highest
FROM employee
WHERE salary < (
    SELECT MAX(salary)
    FROM employee
);


-- Q3: avg pending balance with conditions

SELECT OPEN_BRANCH_ID, AVG(pending_balance) AS avg_balance
FROM account
WHERE status = 'active'
GROUP BY OPEN_BRANCH_ID
HAVING avg_balance < 4300;


-- QD: pagination example

SELECT *
FROM employee
LIMIT 10 OFFSET 10;



-- QE: total number of branches

SELECT COUNT(DISTINCT OPEN_BRANCH_ID) AS total_branches
FROM account;
