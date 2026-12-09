-- 2: Does the day of the week matter

SELECT
  CASE STRFTIME('%w', appointmentday)
    WHEN '0' THEN 'Sunday'
    WHEN '1' THEN 'Monday'
    WHEN '2' THEN 'Tuesday'
    WHEN '3' THEN 'Wednesday'
    WHEN '4' THEN 'Thursday'
    WHEN '5' THEN 'Friday'
    WHEN '6' THEN 'Saturday'
  END AS appointment_day,
  COUNT(*) AS total_appointments,
  SUM(CASE 
      	WHEN no_show = 'Yes' THEN 1 
      	ELSE 0 
      END) AS no_shows,
  ROUND(SUM(CASE 
            	WHEN no_show = 'Yes' THEN 1 
            	ELSE 0 
           	END) * 100.0 / COUNT(*), 2) AS rate_of_no_shows
FROM medicalappointment
GROUP BY appointment_day
ORDER BY rate_of_no_shows DESC;