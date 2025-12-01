SELECT
    cd.course_code AS "Course Code",
    cd.course_instance_id AS "Course Instance ID",
    cd.hp AS "HP",
    cd.periods AS "Period",
    ah.teacher_name AS "Name",
    SUM(CASE WHEN ah.activity_name = 'Lecture' THEN ah.allocated_hours_with_factor ELSE 0 END) AS "Lecture Hours",
    SUM(CASE WHEN ah.activity_name = 'Tutorial' THEN ah.allocated_hours_with_factor ELSE 0 END) AS "Tutorial Hours",
    SUM(CASE WHEN ah.activity_name = 'Lab' THEN ah.allocated_hours_with_factor ELSE 0 END) AS "Lab hours",
    SUM(CASE WHEN ah.activity_name = 'Seminar' THEN ah.allocated_hours_with_factor ELSE 0 END) AS "Seminar Hours",


	COALESCE(SUM(CASE 
  		WHEN ah.activity_name NOT IN ('Lecture', 'Tutorial', 'Lab', 'Seminar', 'Admin', 'Exam') 
  		THEN ah.allocated_hours_with_factor
	END), 0) AS "Other Overhead Hours",

	SUM(CASE WHEN ah.activity_name = 'Admin' THEN ah.allocated_hours_with_factor ELSE 0 END) AS "Admin Hours",
    SUM(CASE WHEN ah.activity_name = 'Exam' THEN ah.allocated_hours_with_factor ELSE 0 END) AS "Exam Hours",
	
    SUM(ah.allocated_hours_with_factor) AS "Total Hours"
FROM v_course_details cd
JOIN v_allocated_hours_breakdown ah
      ON cd.course_instance_id = ah.course_instance_id
WHERE cd.study_year = TO_CHAR(CURRENT_DATE, 'YYYY')
GROUP BY
      cd.course_code,
      cd.course_instance_id,
      cd.hp,
      cd.periods,
      ah.teacher_name
ORDER BY ah.teacher_name, cd.course_instance_id;