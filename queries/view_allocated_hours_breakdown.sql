--CREATE OR REPLACE VIEW public.v_allocated_hours_breakdown AS
SELECT 
	pa.course_instance_id,
	e.employment_id,
	p.first_name || ' ' || p.last_name AS teacher_name,
    j.job_title,
    ta.activity_name,
    (aa.allocated_hours * ta.factor)::numeric(10,2) AS allocated_hours_with_factor
	
FROM allocated_activity aa
	JOIN planned_activity pa ON aa.planned_activity_id = pa.id
	JOIN teaching_activity ta ON pa.teaching_activity_id = ta.id
	JOIN employee e ON aa.employee_id = e.id
	JOIN person p ON e.person_id = p.id
	JOIN job_title j ON e.job_title_id = j.id;
