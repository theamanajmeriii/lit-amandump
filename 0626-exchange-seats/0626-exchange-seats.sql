# Write your MySQL query statement below
SELECT
    id,
    CASE
        WHEN id % 2 = 1 AND next IS NOT NULL THEN next
        WHEN id % 2 = 0 THEN prev
        ELSE student
    END AS student
FROM (
    SELECT *,
           LEAD(student) OVER (ORDER BY id) AS next,
           LAG(student) OVER (ORDER BY id) AS prev
    FROM Seat
) AS cte
ORDER BY id;   