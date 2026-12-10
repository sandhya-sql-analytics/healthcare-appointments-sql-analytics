-- creating doctors table

CREATE TABLE doctors(
    docid INT IDENTITY(1,1) PRIMARY KEY,
  docname VARCHAR(60) NOT NULL,
  specialty VARCHAR(40) NOT NULL,
  city VARCHAR(40) NOT NULL check (city in ('Hyderabad', 'Bengaluru', 'Visakhapatnam'))
  );


-- creating patients table 


CREATE TABLE patients(
  patientid INT IDENTITY(1,1) PRIMARY KEY,
  patientname VARCHAR(60) NOT NULL ,
  age INT,
  insurancetype VARCHAR(40) NOT NULL check (insurancetype in ('Corporate', 'Individual', 'None'))
  );


--creating appointments table

CREATE TABLE appointments (
  appid INT IDENTITY(5001,1) PRIMARY KEY,
  docid INT FOREIGN KEY REFERENCES doctors(docid),
  patientid INT FOREIGN KEY REFERENCES patients(patientid),
  appdate DATE NOT NULL,
  consultationfee DECIMAL(10,2) NOT NULL,
  status VARCHAR(20) NOT NULL CHECK (status in ('Completed', 'Cancelled', 'No-Show'))
  );


---non clustered index


CREATE INDEX IX_appointments_appdate ON appointments(appdate)


--inserting values into doctors
insert into doctors(docname,specialty,city)
values
  
	('Dr. Ananya Rao', 'Cardiology', 'Hyderabad'),
	('Dr. Vikram Nair', 'Orthopedics', 'Bengaluru'),
	('Dr. Meera Devi', 'Dermatology', 'Visakhapatnam'),
	('Dr. Karthikeya', 'Pediatrics', 'Hyderabad')




--inserting data into patients

insert into patients(patientname , age, insurancetype)
values
   
	('Ramesh Babu', 45, 'Corporate'),
	('Swathi Priya', 29, 'Individual'),
	('Suresh Varma', 62, 'Corporate'),
	('Lakshmi Narayana', 34, 'None'),
	('Divya Sree', 24, 'Individual')




--inserting data into appointments


insert into appointments(docid,patientid,appdate,consultationfee,status)
values
  (1, 1, '2026-01-12', 1200.00, 'Completed'),
  (1, 3, '2026-02-05', 1200.00, 'Completed'),
  (2, 2, '2026-02-18', 900.00, 'Completed'),
  (3, 4, '2026-03-10', 700.00, 'Cancelled'),
  (1, 1, '2026-03-22', 1500.00, 'Completed'),
  (2, 3, '2026-04-04', 900.00, 'No-Show')




-- business analytics 


-- query for doctors with zero appointments

select d.docname ,d.specialty , d.city 
from doctors d
left join appointments a
on d.docid = a.docid
where a.appid IS NULL



-- query for complete revenue by specialty 

select d.specialty , sum(a.consultationfee) as totalrevenue
from doctors d
inner join appointments a on d.docid =a.docid
group by d.specialty
order by totalrevenue desc





--query for top-earning doctor per city

WITH citydoc AS(
  select d.docname ,d.city, sum(a.consultationfee) as totalrevenue ,
  DENSE_RANK() OVER(PARTITION BY d.city order by sum(a.consultationfee) desc) AS RNK
  from doctors d
  inner join appointments a
  on d.docid = a.docid
  where a.status='completed'
  group by d.docname , d.city
  )
select docname,city,totalrevenue 
from citydoc
where RNK=1
GO



--query for reporting view 

CREATE VIEW vw_AppointmentDetails AS
  select a.appid , a.appdate ,d.docname ,d.specialty , d.city ,p.patientname ,p.insurancetype ,
a.consultationfee , a.status 
from doctors d
inner join appointments a on d.docid =a.docid
inner join patients p on p.patientid =a.patientid
GO



---stored procedure 


CREATE PROCEDURE sp_GetSpecialtyReport 
@specialty VARCHAR(40)

AS
BEGIN 
select specialty ,city,sum(consultationfee) as totalrevenue , count(appid) as totalappointments
from vw_AppointmentDetails 
where specialty = @specialty
AND status='completed'
group by specialty , city 
order by totalrevenue desc

END
GO

  
  








  
  
