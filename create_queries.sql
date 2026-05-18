-------Patient History------------
select
     p.full_name as Patient_name,
	 d.full_name as Doctor_name,
	 d.specialization,
	 a.appointment_date,
	 a.status,
	 mr.diagnosis,
	 mr.treatment
from patients p 
join appointments a
on p.patient_id = a.patient_id
join doctors d
on a.doctor_id = d.doctor_id
LEFT join medical_records mr
on a.appointment_id = mr.appointment_id
order by a.appointment_date DESC

---------------- Doctor Workload --------------
SELECT 
    d.full_name as Doctor_name,
	d.specialization,
	count(a.appointment_id) as Total_appointments,
	sum(case when a.status = 'completed' then 1 else 0 end) as completed,
	sum(case when a.status = 'scheduled' then 1 else 0 end) as upcoming,
	sum(d.fees) as total_revenue
from doctors d
left join appointments a
on d.doctor_id = a.doctor_id
group by d.full_name , d.specialization
order by Total_appointments DESC;

select * from doctors
--------------- Patient Prescriptions -----------------

select 
    p.full_name as Patient_name,
	pr.medicine,
	pr.dosage,
	pr.frequency,
	pr.duration,
	pr.instruction
from patients p	
join prescriptions pr
on  p.patient_id = pr.patient_id
ORDER by p.full_name;