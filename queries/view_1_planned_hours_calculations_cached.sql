CREATE MATERIALIZED VIEW v_1_planned_hours_calculations_cached AS
SELECT 
    cd.course_code AS "Course Code",
    CONCAT(cd.study_year, '-', cd.course_instance_id::TEXT) AS "Course Instance ID",
    cd.hp AS "HP",
    cd.periods AS "Period",
    cd.num_students AS "# Students",

    COALESCE(SUM(CASE WHEN ph.activity_name = 'Lecture' THEN ph.total_hours_with_factor END), 0) AS "Lecture Hours",
    COALESCE(SUM(CASE WHEN ph.activity_name = 'Tutorial' THEN ph.total_hours_with_factor END), 0) AS "Tutorial Hours",
    COALESCE(SUM(CASE WHEN ph.activity_name = 'Lab' THEN ph.total_hours_with_factor END), 0) AS "Lab Hours",
    COALESCE(SUM(CASE WHEN ph.activity_name = 'Seminar' THEN ph.total_hours_with_factor END), 0) AS "Seminar Hours",
	
    COALESCE(SUM(CASE 
        WHEN ph.activity_name NOT IN ('Lecture', 'Tutorial', 'Lab', 'Seminar', 'Admin', 'Exam') 
        THEN ph.total_hours_with_factor 
    END), 0) AS "Other Overhead Hours",
	
    cd.derived_admin_hours AS "Admin",
    cd.derived_exam_hours AS "Exam",

    (
        COALESCE(SUM(ph.total_hours_with_factor), 0) + 
        cd.derived_admin_hours + 
        cd.derived_exam_hours
    ) AS "Total Hours"
	
FROM v_course_details cd
LEFT JOIN v_planned_hours_breakdown ph ON cd.course_instance_id = ph.course_instance_id
WHERE cd.study_year = TO_CHAR(CURRENT_DATE, 'YYYY')
GROUP BY 
	cd.course_code, 
	CONCAT(cd.study_year, '-', cd.course_instance_id::TEXT), 
	cd.hp, 
	cd.periods,
	cd.num_students, 
	cd.derived_admin_hours, 
	cd.derived_exam_hours;