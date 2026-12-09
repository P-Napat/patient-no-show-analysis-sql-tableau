-- Patient-level risk scoring

SELECT
    DENSE_RANK() OVER (
      	ORDER BY patientid
    ) AS patient_no,
    patientid,
    appointmentid,
    appointmentday,
    no_show,
    COUNT(*) OVER (
        PARTITION BY patientid
        ORDER BY appointmentday
        ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
    ) AS prior_appointments,
    SUM(CASE WHEN no_show = 'Yes' THEN 1 ELSE 0 END) OVER (
        PARTITION BY patientid
        ORDER BY appointmentday
        ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
    ) AS prior_no_shows
FROM medicalappointment
ORDER BY patientid, appointmentday;