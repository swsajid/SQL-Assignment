-- ===============================
-- Question 1
-- Find three employees with the second highest salary
-- ===============================

SELECT *
FROM employee
WHERE salary = (
    SELECT DISTINCT salary
    FROM employee
    ORDER BY salary DESC
    LIMIT 1 OFFSET 1
)
LIMIT 3;


-- ===============================
-- Question 2
-- Find the second highest salary using subquery
-- ===============================

SELECT MAX(salary) AS second_highest_salary
FROM employee
WHERE salary < (
    SELECT MAX(salary) FROM employee
);


-- ===============================
-- Question 3
-- Pending balance conditions
-- ===============================

SELECT 
    OPEN_BRANCH_ID,
    AVG(pending_balance) AS avg_pending_balance
FROM account
WHERE status = 'active'
GROUP BY OPEN_BRANCH_ID
HAVING AVG(pending_balance) < 4300;


-- ===============================
-- Question D
-- Pagination query
-- ===============================

-- Example: Get 10 records starting from the 11th row (Page 2 if page size = 10)

SELECT *
FROM employee
LIMIT 10 OFFSET 10;

-- Explanation:
-- LIMIT = number of records per page
-- OFFSET = number of rows to skip
-- Page 1 → OFFSET 0
-- Page 2 → OFFSET 10
-- Page 3 → OFFSET 20


-- ===============================
-- Question E
-- Total number of branches
-- ===============================

SELECT COUNT(DISTINCT OPEN_BRANCH_ID) AS total_branches
FROM account;
