# Healthcare & Clinic Operations Analytics (SQL Server)

## Project Overview
An end-to-end **SQL Server (T-SQL)** database and analytics project designed to track doctor utilization, specialty-wise consultation revenue, regional top-performing doctors, and appointment outcomes across multi-city clinics.

## Database Schema
* **`Doctors`**: Doctor profiles, medical specialties (`Cardiology`, `Orthopedics`, `Dermatology`, `Pediatrics`), and clinic cities (`Hyderabad`, `Bengaluru`, `Visakhapatnam`).
* **`Patients`**: Patient demographics and insurance coverage tiers (`Corporate`, `Individual`, `None`).
* **`Appointments`**: Transactional appointment logs linked via Foreign Keys with `CHECK` constraints on status (`Completed`, `Cancelled`, `No-Show`) and a non-clustered index on `AppDate`.

## SQL Concepts Demonstrated
* **Database Architecture**: Normalized tables with `IDENTITY` keys, `FOREIGN KEY` constraints, domain `CHECK` rules, and indexing (`IX_appointments_appdate`).
* **Joins & Utilization Gaps**: `LEFT JOIN ... IS NULL` to identify underutilized doctors with zero scheduled appointments (`Dr. Karthikeya`).
* **CTEs & Window Functions**: Used `WITH` + `DENSE_RANK() OVER (PARTITION BY City ORDER BY ...)` to isolate the top revenue-generating doctor in each city.
* **BI & Reporting Layer**: Built `vw_AppointmentDetails` view for Power BI dashboards and `sp_GetSpecialtyReport` stored procedure for parameterized specialty reporting.

## Key Business Insights
1. **Top Revenue Specialty**: **Cardiology** leads completed consultation revenue (`₹3,900`), driven by repeat corporate patients in Hyderabad.
2. **Capacity & Utilization**: Identified doctors with zero appointments (`Pediatrics`) to optimize clinic scheduling.
3. **Appointment Attrition**: Tracked `Cancelled` and `No-Show` rates alongside completed visits inside the reporting view.
