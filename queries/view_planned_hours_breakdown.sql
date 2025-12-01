CREATE OR REPLACE VIEW v_planned_hours_breakdown AS
SELECT 
    pa.course_instance_id,
    ta.activity_name,
    pa.planned_hours AS raw_hours,
    (pa.planned_hours * ta.factor)::DECIMAL(10,2) AS total_hours_with_factor
FROM planned_activity pa
JOIN teaching_activity ta ON pa.teaching_activity_id = ta.id;