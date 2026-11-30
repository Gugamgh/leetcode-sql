-- 1 --
;WITH ManagerReports AS (
    SELECT e1.id, e1.name, COUNT(*) AS managerReports
    FROM Employee AS e1
    INNER JOIN Employee AS e2
        ON e1.id = e2.managerId
    GROUP BY e1.id, e1.name
)

SELECT name
FROM ManagerReports
WHERE managerReports >= 5;

-- 2 --
SELECT name
FROM Employee
WHERE id IN (
	SELECT managerId
	FROM Employee
	GROUP BY managerId
	HAVING COUNT(*) >= 5
);