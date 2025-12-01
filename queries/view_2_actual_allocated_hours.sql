CREATE OR REPLACE VIEW v_2_actual_allocated_hours AS
SELECT 
    cd.course_code AS "Course Code",
	CONCAT(cd.study_year, '-', cd.course_instance_id::TEXT) AS "Course Instance ID",
    cd.hp AS "HP",
    ah.teacher_name AS "Teacher's Name",
    ah.job_title AS "Designation",

    COALESCE(SUM(CASE WHEN ah.activity_name = 'Lecture' THEN ah.allocated_hours_with_factor END), 0) AS "Lecture Hours",
    COALESCE(SUM(CASE WHEN ah.activity_name = 'Tutorial' THEN ah.allocated_hours_with_factor END), 0) AS "Tutorial Hours",
    COALESCE(SUM(CASE WHEN ah.activity_name = 'Lab' THEN ah.allocated_hours_with_factor END), 0) AS "Lab Hours",
    COALESCE(SUM(CASE WHEN ah.activity_name = 'Seminar' THEN ah.allocated_hours_with_factor END), 0) AS "Seminar Hours",

    COALESCE(SUM(CASE 
        WHEN ah.activity_name NOT IN ('Lecture', 'Tutorial', 'Lab', 'Seminar', 'Admin', 'Exam') 
        THEN ah.allocated_hours_with_factor 
    END), 0) AS "Other Overhead Hours",

    COALESCE(SUM(CASE WHEN ah.activity_name = 'Admin' THEN ah.allocated_hours_with_factor END), 0) AS "Admin",
    COALESCE(SUM(CASE WHEN ah.activity_name = 'Exam' THEN ah.allocated_hours_with_factor END), 0) AS "Exam",

    COALESCE(SUM(ah.allocated_hours_with_factor), 0) AS "Total"

FROM v_course_details cd
JOIN v_allocated_hours_breakdown ah ON cd.course_instance_id = ah.course_instance_id
WHERE cd.study_year = TO_CHAR(CURRENT_DATE, 'YYYY')
GROUP BY 
    cd.course_code, 
	cd.periods,
    CONCAT(cd.study_year, '-', cd.course_instance_id::TEXT), 
    cd.hp, 
    ah.teacher_name, 
    ah.job_title
ORDER BY cd.course_code, ah.teacher_name;