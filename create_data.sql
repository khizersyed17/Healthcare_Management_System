INSERT INTO patients
(full_name, email, phone_no, date_of_birth,
gender, blood_group, address, city,
insurance_provider, insurance_number,
emergency_name, emergency_phone, 
emergency_relation)
VALUES
('Ahmed Khan', 'ahmed@gmail.com', '0301-1111111',
'1990-05-15', 'male', 'B+', 'Block 5 Clifton',
'Karachi', 'Jubilee Insurance', 'JI-001',
'Ali Khan', '0301-9999999', 'Brother'),

('Sara Ali', 'sara@gmail.com', '0312-2222222',
'1985-08-22', 'female', 'A+', 'DHA Phase 6',
'Karachi', 'EFU Insurance', 'EFU-002',
'Bilal Ali', '0312-8888888', 'Husband'),

('Bilal Malik', 'bilal@gmail.com', '0333-3333333',
'1995-03-10', 'male', 'O+', 'Gulshan Block 13',
'Karachi', 'State Life', 'SL-003',
'Zara Malik', '0333-7777777', 'Sister');

INSERT INTO doctors
(full_name, email, phone, specialization,
qualification, experience_year, fees, 
available_days, city)
VALUES
('Dr. Hassan Sheikh', 'hassan@medcare.com',
'0300-1111111', 'Cardiologist', 'FCPS',
15, 3000.00, 'Mon-Fri', 'Karachi'),

('Dr. Ayesha Noor', 'ayesha@medcare.com',
'0300-2222222', 'Dermatologist', 'MBBS',
8, 2000.00, 'Mon-Sat', 'Karachi'),

('Dr. Usman Raza', 'usman@medcare.com',
'0300-3333333', 'General Physician', 'MBBS',
5, 1500.00, 'Mon-Fri', 'Karachi');

INSERT INTO appointments
(patient_id, doctor_id, appointment_date,
appointment_time, status, reason)
VALUES
(1, 1, '2026-05-01', '10:00:00', 
'completed', 'Chest pain'),

(2, 2, '2026-05-02', '11:00:00', 
'completed', 'Skin allergy'),

(3, 3, '2026-05-03', '09:00:00', 
'completed', 'Fever'),

(1, 2, '2026-05-10', '14:00:00', 
'scheduled', 'Skin checkup'),

(2, 1, '2026-05-15', '10:00:00', 
'scheduled', 'Heart checkup');

alter table medical_records
rename column diognosis TO diagnosis

INSERT INTO medical_records
(patient_id, doctor_id, appointment_id,
diagnosis, treatment, follow_up_date)
VALUES
(1, 1, 1, 'Mild cardiac arrhythmia',
'ECG recommended, rest advised',
'2026-05-15'),

(2, 2, 2, 'Contact dermatitis',
'Antihistamine prescribed',
'2026-05-10'),

(3, 3, 3, 'Viral fever',
'Paracetamol, rest, fluids',
'2026-05-07');

INSERT INTO prescriptions
(record_id, patient_id, medicine,
dosage, frequency, duration, instruction)
VALUES
(1, 1, 'Aspirin', '75mg', 
'Once daily', '30 days', 
'Take after meal'),

(1, 1, 'Metoprolol', '25mg',
'Twice daily', '30 days',
'Take with water'),

(2, 2, 'Cetirizine', '10mg',
'Once daily', '7 days',
'Take at night'),

(3, 3, 'Paracetamol', '500mg',
'Three times daily', '5 days',
'Take after meal');
