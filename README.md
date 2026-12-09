# Patient No-Show Analysis (SQLite Online & Tableau Public)

**Interactive Dashboard:** [View on Tableau Public](https://public.tableau.com/views/Medical_Appointment/AppointmentNo-ShowDashboard)

## Project Overview
End-to-end data analytics project analyzing **110,521 medical appointment records** using **SQLite Online** and **Tableau Public**. The objective is to identify key drivers of missed appointments, build a leakage-free patient-level risk view (`v_appointment_risk`), and provide an interactive dashboard to support clinic follow-ups.

## Key Findings & Deeper Insights
* **Baseline No-Show Rate:** **20.19%** across 110,521 appointments.
* **Lead Time Effect:** Same-day bookings have a very low no-show rate (**4.65%**), whereas appointments scheduled **8+ days in advance** show substantially higher no-show rates.
* **SMS vs. Lead Time:** Looking at overall averages alone can be misleading because same-day appointments rarely receive SMS. When evaluated within lead-time buckets (especially **8+ days**), receiving an SMS is associated with a lower no-show rate.
* **Risk Tier Validation:** Segmenting appointments into `High Risk`, `Medium Risk`, `Low Risk`, and `New Patient - Monitor` separates high-risk bookings (32.32% actual no-show rate) from low-risk ones (10.37%).

## Technical Highlights (`v_appointment_risk`)
* **Preventing Data Leakage:** Used `COUNT(*) OVER (PARTITION BY PatientId ORDER BY AppointmentDay ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING)` and conditional `SUM(...)` so only prior appointments are counted when evaluating a given visit.
* **Safe Rate Calculation:** Wrapped denominator with `NULLIF(prior_appointments, 0)` to prevent division-by-zero errors on first-time or first-recorded visits.
* **Actionable Tiering:** Combined historical no-show ratio and `lead_time_days` in a `CASE WHEN` rule to flag appointments needing extra follow-up.

## Business Recommendations
* **Prioritize High-Risk Outreach:** Focus reminder calls or follow-ups on `High Risk` appointments—especially long-lead bookings and patients with prior no-shows—to reduce wasted clinic slots.
* **Target Reminders by Lead Time:** Ensure advance bookings with longer lead times receive timely reminders rather than treating all appointments identically.

## Dashboard Preview
![Appointment No-Show Dashboard](assets/dashboard_overview.png)

## Repository Structure
* `sql/` — Sequential SQL scripts (`01`–`09`) covering data cleaning, EDA, window functions, and `v_appointment_risk`
* `data/` — Cleaned appointment dataset and risk-scored CSV output
* `assets/` — Dashboard screenshot(s)
