-- 6: Which neighborhoods have the highest risk? 

 SELECT
	Neighbourhood, 
    COUNT(*) as total_appointments, 
    ROUND(SUM(CASE WHEN no_show = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) as no_show_rate, 
    RANK() OVER (ORDER BY ROUND(SUM(CASE WHEN no_show = 'Yes' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) DESC) as risk_rank
	FROM medicalappointment
    GROUP BY Neighbourhood
    HAVING COUNT(*) >= 100
    ORDER BY no_show_rate DESC
    LIMIT 15;