create table patients (
 patient_id serial PRIMARY key,
 full_name varchar(100),
 email varchar(50) unique,
 phone_no varchar(20),
 date_of_birth date,
 gender varchar(7) CHECK (gender in ('male','female')),
 blood_group varchar(5) CHECK (blood_group in ('A+', 'A-','B+','B-','O+','O-','AB+','AB-')),
 address text,
 city varchar(50),
 ---Insurance Info---
 insurance_provider varchar(50),
 insurance_number varchar(50), 
 insurance_expiry Date,
 ----Emergency Contact---
 emergency_name varchar(100),
 emergency_phone varchar(20),
 emergency_relation varchar(100),
 created_at timestamp DEFAULT current_timestamp 
);

create table doctors(
 doctor_id serial primary key,
 full_name varchar(100),
 email varchar(100) UNIQUE,
 phone VARCHAR(20),
 gender varchar(10),
 specialization varchar(200),
 qualification varchar(100),
 experience_year int,
 fees decimal(10,2),
 available_days varchar(100),
 city varchar(50),
 created_at timestamp DEFAULT current_timestamp
);

create table appointments(
 appointment_id serial primary key,
 patient_id int not null references patients(patient_id),
 doctor_id int not null REFERENCES doctors(doctor_id),
 appointment_date date not null,
 appointment_time TIME not null,
 status varchar(50) DEFAULT 'scheduled' check(status in ('scheduled','completed','cancelled','no_show')),
 reason text,
 note TEXT,
 created_at TIMESTAMP DEFAULT current_timestamp,
 UNIQUE(doctor_id, appointment_date, appointment_time)
);

create table medical_records(
 record_id serial primary key,
 patient_id int not null references patients(patient_id),
 doctor_id int not null references doctors(doctor_id),
 appointment_id int not null references appointments(appointment_id),
 diagnosis text not null,
 treatment TEXT,
 follow_up_date date,
 record_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
); 

CREATE TABLE prescriptions(
 prescription_id serial primary key,
 record_id int not null references medical_records(record_id),
 patient_id int not null references patients(patient_id),
 medicine varchar(200),
 dosage VARCHAR(100),
 frequency VARCHAR(100),
 duration varchar(100),
 instruction TEXT,
 prescribed_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
