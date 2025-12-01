--CREATE OR REPLACE VIEW v_course_details AS
SELECT 
    c.course_code,
    c.course_name,
    ci.id AS course_instance_id,
    cl.hp,
    ci.num_students,
    ci.study_year,

    STRING_AGG(cip.study_period::text, ', ') AS periods,
    (32 + (0.725 * ci.num_students))::DECIMAL(10,2) AS derived_exam_hours,
    ((2 * cl.hp) + 28 + (0.2 * ci.num_students))::DECIMAL(10,2) AS derived_admin_hours
	
FROM course_instance ci
JOIN course_layout cl ON ci.course_layout_id = cl.id
JOIN course c ON cl.course_id = c.id
LEFT JOIN course_instance_period cip ON ci.id = cip.course_instance_id
GROUP BY c.course_code, c.course_name, ci.id, cl.hp, ci.num_students, ci.study_year;