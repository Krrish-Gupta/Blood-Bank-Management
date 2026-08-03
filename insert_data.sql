USE BloodBankManagement;

INSERT INTO Hospital (hospital_name, city, state, phone) VALUES
('City Hospital','Jammu','Jammu & Kashmir','9876543210'),
('Government Medical College','Jammu','Jammu & Kashmir','9876543211'),
('Apollo Hospital','Delhi','Delhi','9876543212'),
('Fortis Hospital','Delhi','Delhi','9876543213'),
('AIIMS','New Delhi','Delhi','9876543214');


INSERT INTO Donor
(first_name,last_name,gender,date_of_birth,blood_group,phone,email,city,last_donation_date)
VALUES
('Rahul','Sharma','Male','2000-05-12','A+','9000000001','rahul@gmail.com','Jammu','2025-12-15'),
('Priya','Verma','Female','1999-08-20','O+','9000000002','priya@gmail.com','Delhi','2026-01-05'),
('Aman','Singh','Male','1998-11-18','B+','9000000003','aman@gmail.com','Jammu','2025-11-25'),
('Neha','Kapoor','Female','2001-03-09','AB+','9000000004','neha@gmail.com','Delhi','2026-02-10'),
('Rohan','Gupta','Male','1997-07-14','O-','9000000005','rohan@gmail.com','Jammu','2025-10-30');


INSERT INTO Recipient
(first_name,last_name,gender,blood_group,phone,city)
VALUES
('Ankit','Sharma','Male','A+','9111111111','Jammu'),
('Sneha','Mehta','Female','O+','9222222222','Delhi'),
('Ritika','Arora','Female','AB+','9333333333','Delhi'),
('Vikas','Kumar','Male','B+','9444444444','Jammu'),
('Deepak','Singh','Male','O-','9555555555','Jammu');


INSERT INTO BloodInventory
(blood_group,units_available)
VALUES
('A+',15),
('A-',5),
('B+',12),
('B-',4),
('AB+',8),
('AB-',2),
('O+',20),
('O-',6);

INSERT INTO Donation
(donor_id,hospital_id,donation_date,quantity_ml)
VALUES
(1,1,'2025-12-15',450),
(2,3,'2026-01-05',450),
(3,2,'2025-11-25',350),
(4,4,'2026-02-10',450),
(5,1,'2025-10-30',450);

INSERT INTO BloodUnit
(donation_id,blood_group,expiry_date,status)
VALUES
(1,'A+','2026-03-15','Available'),
(2,'O+','2026-04-05','Available'),
(3,'B+','2026-02-25','Issued'),
(4,'AB+','2026-05-10','Available'),
(5,'O-','2026-01-30','Expired');

INSERT INTO BloodRequest
(recipient_id,hospital_id,blood_group,units_required,request_date,status)
VALUES
(1,1,'A+',2,'2026-02-01','Approved'),
(2,3,'O+',1,'2026-02-02','Pending'),
(3,4,'AB+',3,'2026-02-03','Completed'),
(4,2,'B+',2,'2026-02-04','Approved'),
(5,1,'O-',1,'2026-02-05','Rejected');

INSERT INTO Staff
(hospital_id,first_name,last_name,designation,phone)
VALUES
(1,'Rakesh','Sharma','Lab Technician','9666666661'),
(2,'Anjali','Verma','Doctor','9666666662'),
(3,'Suresh','Singh','Nurse','9666666663'),
(4,'Pooja','Kapoor','Receptionist','9666666664'),
(5,'Manish','Gupta','Administrator','9666666665');

INSERT INTO BloodIssue
(request_id,unit_id,issue_date)
VALUES
(1,1,'2026-02-02'),
(3,4,'2026-02-04'),
(4,3,'2026-02-05');