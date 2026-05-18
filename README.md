# Healthcare Management System — PostgreSQL

## Project Overview
A production-level Healthcare Management database 
designed in PostgreSQL to manage patients, doctors,
appointments, medical records, and prescriptions
for a complete hospital management solution.

## Database Schema
- **Patients** — Patient records with insurance 
  and emergency contact details
- **Doctors** — Doctor profiles with specialization
  and availability
- **Appointments** — Patient-Doctor scheduling
  (Many-to-Many relationship)
- **Medical Records** — Diagnosis and treatment history
- **Prescriptions** — Medicine and dosage details

## Key Concepts Used
- Advanced Schema Design — 5 related tables
- Many-to-Many Relationships via Junction Table
- CHECK Constraints & DEFAULT Values
- Complex Multi-table JOINs
- Patient History Report
- Doctor Workload Analysis
- Prescription Management Queries

## Tools Used
- PostgreSQL
- pgAdmin 4

## Business Reports Generated
- Complete Patient History with Doctor Details
- Doctor Appointment & Revenue Report
- Patient Prescription History
