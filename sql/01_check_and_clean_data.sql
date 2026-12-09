--Check and Clean data

SELECT * FROM medicalappointment
LIMIT 10;

ALTER TABLE medicalappointment RENAME COLUMN hipertension TO hypertension;
ALTER TABLE medicalappointment RENAME COLUMN handcap TO disability_count;

SELECT 
	disability_count, 
    COUNT(*)
FROM medicalappointment
GROUP BY disability_count;


SELECT 
	ScheduledDay, 
    AppointmentDay 
FROM medicalappointment
LIMIT 10;

ALTER TABLE medicalappointment
ADD COLUMN ScheduledDay_clean TEXT;

ALTER TABLE medicalappointment
ADD COLUMN AppointmentDay_clean TEXT;

UPDATE medicalappointment
SET ScheduledDay_clean = datetime(scheduledday),
    AppointmentDay_clean = date(appointmentday);
    

ALTER TABLE medicalappointment
RENAME COLUMN ScheduledDay_clean TO ScheduledDay;

ALTER TABLE medicalappointment
RENAME COLUMN AppointmentDay_clean TO AppointmentDay;



ALTER TABLE medicalappointment ADD COLUMN lead_time_days INT; 

UPDATE medicalappointment
SET lead_time_days = CAST(
    julianday(DATE(AppointmentDay)) - julianday(DATE(ScheduledDay))
    AS INTEGER
);