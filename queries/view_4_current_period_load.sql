CREATE OR REPLACE VIEW v_4_current_period_load AS
SELECT 
    ah.employment_id AS "Employment ID",
    ah.teacher_name AS "Name",
    cip.study_period AS "Period",
    COUNT(DISTINCT ah.course_instance_id) AS "Number of Courses"
FROM v_allocated_hours_breakdown ah
JOIN course_instance_period cip ON ah.course_instance_id = cip.course_instance_id
WHERE cip.study_period = 'P1' 
GROUP BY ah.employment_id, ah.teacher_name, cip.study_period
HAVING COUNT(DISTINCT ah.course_instance_id) > 1 
ORDER BY "Number of Courses" DESC;