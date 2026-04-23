

SELECT SUM(t.total_spent) AS total_amount_of_vip_students
FROM (
    SELECT 
        student_id, 
        SUM(amount) AS total_spent
    FROM payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS t;