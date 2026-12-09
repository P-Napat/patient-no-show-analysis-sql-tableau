-- 1: What's our overall no-show rate?

SELECT
	no_show,
    COUNT(*) as total_appointments,
    ROUND(COUNT(*) *100.0 / (SELECT COUNT(*) FROM medicalappointment), 2 ) as pct_of_total
FROM medicalappointment
GROUP by no_show 