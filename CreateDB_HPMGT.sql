----Create Database----
Create Database HospitalManagementDB;
use HospitalManagementDB;
------------Create--------------------
----1.Create Table Department----
create table Departments(
DepartmentID int primary key identity,
DepartmentName varchar(100),
Location Varchar(100)
);
----2.Create Table Doctors----
create table Doctors(
DoctorID int primary key identity(101,1),
DoctorName varchar(100),
Specialization varchar(50),
Phone varchar(50),
DepartmentID int constraint dp references  Departments(DepartmentID)
);
----3.Create Table Patients----
create table Patients(
PatientID int primary key identity(201,1),
PatientName varchar(100),
Gender varchar(10),
DOB date ,
Address varchar(200),
Phone varchar(15)
);
----4.Create Table Appointments----
create table Appointments(
AppointmentID int primary key identity(301,1),
PatientID int constraint pd references Patients(PatientID),
DoctorID  int constraint did references Doctors(DoctorID),
AppointmentDate date ,
Status varchar(20),
);
----5.Create Table Treatments----
create table Treatments(
TreatmentID int primary key identity(401,1),
PatientID int constraint pd1 references Patients(PatientID),
DoctorID  int constraint did1 references Doctors(DoctorID),
Diagnosis varchar(200),
TreatmentDate date,
Prescription varchar(500)
);
----6.Create Table Billing----
create table Billing(
BillID int primary key identity(501,1),
PatientID int constraint pd2 references Patients(PatientID),
Amount float,
BillDate date ,
PaymentStatus varchar(50)
);
------------Insert--------------------
----1.Insert Table Departments----
insert into Departments (DepartmentName, Location) values
('Cardiology', 'Building A'),
('Neurology', 'Building B'),
('Orthopedics', 'Building C'),
('Pediatrics', 'Building D'),
('Dermatology', 'Building E'),
('Radiology', 'Building F'),
('Emergency', 'Ground Floor'),
('Oncology', 'Building G'),
('ENT', 'Building H'),
('Gynecology', 'Building I');
----2.Insert Table Doctors----
insert into Doctors (DoctorName, Specialization, Phone, DepartmentID) values
('Dr. Amit Sharma', 'Cardiologist', '9876543210', 1),
('Dr. Neha Patil', 'Neurologist', '9876543211', 2),
('Dr. Rohit Kulkarni', 'Orthopedic', '9876543212', 3),
('Dr. Sneha Joshi', 'Pediatrician', '9876543213', 4),
('Dr. Priya Deshmukh', 'Dermatologist', '9876543214', 5),
('Dr. Karan Mehta', 'Radiologist', '9876543215', 6),
('Dr. Anjali Verma', 'Emergency Specialist', '9876543216', 7),
('Dr. Vikram Singh', 'Oncologist', '9876543217', 8),
('Dr. Pooja Shah', 'ENT Specialist', '9876543218', 9),
('Dr. Riya Nair', 'Gynecologist', '9876543219', 10);
----3.Insert Table Patients----
insert into Patients (PatientName, Gender, DOB, Address, Phone) values
('Aarav Patil', 'Male', '2000-05-15', 'Pune', '9876500001'),
('Siya Sharma', 'Female', '1998-08-22', 'Mumbai', '9876500002'),
('Rohan Kulkarni', 'Male', '1995-12-10', 'Nashik', '9876500003'),
('Ananya Joshi', 'Female', '2001-03-18', 'Nagpur', '9876500004'),
('Vivaan Deshmukh', 'Male', '1997-07-25', 'Aurangabad', '9876500005'),
('Isha Mehta', 'Female', '1999-11-30', 'Thane', '9876500006'),
('Aditya Verma', 'Male', '1996-01-12', 'Solapur', '9876500007'),
('Pooja Nair', 'Female', '2002-09-05', 'Kolhapur', '9876500008'),
('Kunal Shah', 'Male', '1994-06-20', 'Satara', '9876500009'),
('Sneha Pawar', 'Female', '2000-04-28', 'Sangli', '9876500010');
----4.Insert Table Appointments----
insert into Appointments (PatientID, DoctorID, AppointmentDate, Status) values
(201, 101, '2026-06-15', 'Completed'),
(202, 102, '2026-06-16', 'Pending'),
(203, 103, '2026-06-17', 'Completed'),
(204, 104, '2026-06-18', 'Cancelled'),
(205, 105, '2026-06-19', 'Pending'),
(206, 106, '2026-06-20', 'Completed'),
(207, 107, '2026-06-21', 'Pending'),
(208, 108, '2026-06-22', 'Completed'),
(209, 109, '2026-06-23', 'Cancelled'),
(210, 110, '2026-06-24', 'Pending');
----5.Insert Table Treatments----
insert into Treatments (PatientID, DoctorID, Diagnosis, TreatmentDate, Prescription) values
(201, 101, 'High Blood Pressure', '2026-06-15', 'Amlodipine 5mg once daily'),
(202, 102, 'Migraine', '2026-06-16', 'Paracetamol + Rest'),
(203, 103, 'Knee Pain', '2026-06-17', 'Calcium tablets + Exercise'),
(204, 104, 'Fever', '2026-06-18', 'Paracetamol 650mg'),
(205, 105, 'Skin Allergy', '2026-06-19', 'Antihistamine cream'),
(206, 106, 'Chest Infection', '2026-06-20', 'Antibiotics for 5 days'),
(207, 107, 'Minor Injury', '2026-06-21', 'Painkiller + Bandage'),
(208, 108, 'Tumor Screening', '2026-06-22', 'MRI Scan advised'),
(209, 109, 'Ear Infection', '2026-06-23', 'Ear drops twice daily'),
(210, 110, 'Routine Checkup', '2026-06-24', 'Vitamin supplements');
----6.Insert Table Billing----
insert into Billing (PatientID, Amount, BillDate, PaymentStatus) values
(201, 2500.00, '2026-06-15', 'Paid'),
(202, 1800.50, '2026-06-16', 'Pending'),
(203, 3200.75, '2026-06-17', 'Paid'),
(204, 1500.00, '2026-06-18', 'Pending'),
(205, 2750.25, '2026-06-19', 'Paid'),
(206, 4100.00, '2026-06-20', 'Paid'),
(207, 950.50,  '2026-06-21', 'Pending'),
(208, 5200.00, '2026-06-22', 'Paid'),
(209, 1300.75, '2026-06-23', 'Pending'),
(210, 2200.00, '2026-06-24', 'Paid');
------------Select--------------------
----1.Fetch Data From Table Departments----
select * from Departments;
----2.Fetch Data From Table Doctors----
select * from Doctors;
----3.Fetch Data From Table Patients----
select * from Patients;
----4.Fetch Data From Table Appointments----
select * from Appointments;
----5.Fetch Data From Table Treatments----
select * from Treatments;
----6.Fetch Data From Table Billing----
select * from Billing;
------------Where Clause--------------------
----1.Find Female Patients----
select * from Patients where Gender='Female';
----2.Find Male Patients----
select * from Patients where Gender='Male';
------------Having Clause--------------------
----1.Display payment statuses where total billing amount is greater than or equal to 5500.----
select PaymentStatus,sum(Amount) as'Sum Of Amount' from Billing 
Group by PaymentStatus having sum(Amount)>=5500
------------Order By Clause--------------------
----1.Display Descending order of DoctorID.
select * from Doctors order by DoctorID desc
------------Joins--------------------
----1.Inner Join.
select a.DepartmentID,DepartmentName,DoctorID,DoctorName 
from Departments a join Doctors b
on a.DepartmentID=b.DepartmentID
----2.Left Outer Join.
select a.DepartmentID,DepartmentName,DoctorID,DoctorName 
from Departments a left join Doctors b
on a.DepartmentID=b.DepartmentID
----3.Right Outer Join.
select a.DepartmentID,DepartmentName,DoctorID,DoctorName 
from Departments a Right join Doctors b
on a.DepartmentID=b.DepartmentID
------------Functions--------------------
----1.Sum().
select sum(Amount)as "Sum of Amount" from Billing
----2.Avg().
select avg(Amount)as "Average of Amount" from Billing
----3.Max().
select max(Amount)as "Max of Amount" from Billing
----4.Min().
select min(Amount)as "Min of Amount" from Billing
----5.Count().
select count(*)as "Count of Amount" from Billing
------------Window Functions--------------------
----1.Row_Number() Function.
select BillID,Amount, Row_Number() over(order by amount desc) as "Row_Number" from billing 
----2.Rank() Function.
select BillID,Amount, Rank() over(order by amount desc) as "Rank" from billing 
----3.Dense_Rank() Function.
select BillID,Amount, Dense_Rank() over(order by amount desc) as "Dense_Rank" from billing 
------------Stored Procedure--------------------
----1.Add New Patient.
create procedure SP_Addnewprcedure
@pname varchar(100),
@gender varchar(20),
@Dob date,
@address varchar(200),
@phone varchar(200)
as 
begin 
insert into Patients(PatientName,Gender,DOB,Address,Phone)
values(
@pname,@gender,@Dob,@address,@phone)
end
exec SP_Addnewprcedure'Rani More','Female','2000-10-02','Pune','1234567891'
exec SP_Addnewprcedure'Riya Jadhav','Female','2004-05-02','Nashik','1235567891'
select * from Patients
select * from Doctors
select * from Appointments
----2.Book Appointment.
create procedure SP_BookAppointment 
@pid int,
@did int,
@appointmentdate datetime,
@status varchar(20)
as 
begin 
insert into Appointments(PatientID,DoctorID,AppointmentDate,Status)
values(@pid,@did,@appointmentdate,@status)
end
exec SP_BookAppointment 201,101,'2026-05-05','Completed'
select * from Appointments
----3.Generate Bill.
create procedure SP_GenerateBill 
@pid int,
@amount decimal(10,2)
as 
begin
insert into Billing(PatientID,Amount,BillDate,PaymentStatus)
values(@pid,@amount,GETDATE(),'Pending')
end
exec SP_GenerateBill 201,5000
select * from Billing
------------Fuctions--------------------
----1.Calculate Patient Age.
create function PatientAge(@DOB Date)
Returns int
as 
begin 
return datediff(year,@DOB,Getdate())
end
select dbo.PatientAge('2005-03-16') as Age;
----2.Calculate Total Bill Amount.
create function TotalBill(@PatientID int)
Returns float
as 
begin 
declare @Total float
select @Total=sum(Amount) from Billing
where PatientID=@PatientID
return ISNULL(@Total,0)
end
select dbo.TotalBill(201) as Total_Bill
------------Triggers--------------------
----1.Prevent Duplicate Appointment.
CREATE TRIGGER Trg_PVTDuplicate
ON Appointments
INSTEAD OF INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM Appointments A
        INNER JOIN inserted I
        ON A.PatientID = I.PatientID
        AND A.DoctorID = I.DoctorID
        AND A.AppointmentDate = I.AppointmentDate
    )
    BEGIN
        PRINT 'Duplicate Appointment Not Allowed'
    END
    ELSE
    BEGIN
        INSERT INTO Appointments
        (PatientID, DoctorID, AppointmentDate, Status)
        SELECT
        PatientID, DoctorID, AppointmentDate, Status
        FROM inserted
    END
END
insert into Appointments values(201,102,'2026-02-12','Pending')
select * from Appointments
----2.Audit Patient Updates.
CREATE TABLE PatientAudit(
    AuditID INT PRIMARY KEY IDENTITY(1,1),
    PatientID INT,
    OldName VARCHAR(100),
    NewName VARCHAR(100),
    UpdatedDate DATETIME
);
CREATE TRIGGER trg_AuditPatientUpdates
ON Patients
AFTER UPDATE
AS
BEGIN
    INSERT INTO PatientAudit
    (PatientID, OldName, NewName, UpdatedDate)

    SELECT
        D.PatientID,
        D.PatientName,
        I.PatientName,
        GETDATE()
    FROM deleted D
    INNER JOIN inserted I
    ON D.PatientID = I.PatientID
END
UPDATE Patients
SET PatientName = 'Roshan Dighe'
WHERE PatientID = 205
select * from Patients
------------Views--------------------
----1.Doctor Appointment View.
create view Doctor_Appointment as
select a.DoctorID,
    a.DoctorName,
    a.Specialization,
    b.AppointmentID,
    b.PatientID,
    b.AppointmentDate,
    b.Status from Doctors a inner join Appointments b
on a.DoctorID=b.DoctorID
select * from Doctor_Appointment
----2.Patient Billing View.
create view Patinet_Bill as
select a.PatientID,a.PatientName,a.Gender,a.DOB,a.Address,a.Phone,
b.BillID,b.Amount,b.BillDate,b.PaymentStatus 
from Patients a inner join Billing b
on a.PatientID=b.PatientID
select * from Patinet_Bill
------------Sample Reports--------------------
----1.Total Patients Department Wise.
select DepartmentName,count(a.PatientID)as'Total_Patients' 
from Patients a inner join Treatments b
on a.PatientID=b.PatientID join Doctors c 
on b.DoctorID=c.DoctorID join Departments d
on c.DepartmentID=d.DepartmentID group by DepartmentName
----2.Doctor Wise Appointment Count.
select DoctorName,count(b.AppointmentID) as'Total_Appointment' 
from Doctors a join Appointments b
on a.DoctorID=b.DoctorID group by DoctorName
----3.Monthly Revenue Report.
SELECT
    YEAR(BillDate) AS YearNo,
    MONTH(BillDate) AS MonthNo,
    SUM(Amount) AS Revenue
FROM Billing
GROUP BY YEAR(BillDate), MONTH(BillDate)
----4.Top 5 Doctors by Appointments.
SELECT TOP 5
    DoctorID,
    COUNT(*) AS TotalAppointments
FROM Appointments
GROUP BY DoctorID
ORDER BY TotalAppointments DESC
----5.Pending Payments Report.
select * from Billing where PaymentStatus='Pending'
----6.Daily Appointment Report.
SELECT
    CAST(AppointmentDate AS DATE) AS AppointmentDay,
    COUNT(*) AS TotalAppointments
FROM Appointments
GROUP BY CAST(AppointmentDate AS DATE)