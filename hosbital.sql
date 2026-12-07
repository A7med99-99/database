DROP USER hospital_admin CASCADE;

CREATE USER ahmed IDENTIFIED BY a123;
grant resource to ahmed;
grant create session to ahmed;
alter user ahmed quota unlimited on users;

DEFAULT TABLESPACE Users;
TEMPORARY TABLESPACE Temp; 
QUOTA UNLIMITED ON Users;

create user admin identified by a123;

GRANT CREATE SESSION TO ahmed;
GRANT CREATE TABLE TO ahmed;
GRANT CREATE VIEW TO ahmed;
GRANT CREATE SEQUENCE TO ahmed;
GRANT CREATE TRIGGER TO ahmed;

CREATE ROLE doctor_role;
CREATE ROLE reception_role;

GRANT SELECT, UPDATE ON Medical_Record TO doctor_role;
GRANT SELECT, INSERT, UPDATE ON Prescription TO doctor_role;

GRANT SELECT, INSERT, UPDATE ON Patient TO reception_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON Appointment TO reception_role;


SELECT * FROM DBA_SYS_PRIVS WHERE GRANTEE = 'DOCTOR_ROLE';


CREATE TABLE Department (
    department_id INTEGER PRIMARY KEY,
    department_Name VARCHAR2(50) NOT NULL,
    phone_Extension VARCHAR2(20),
    location VARCHAR2(50)
);

CREATE TABLE Doctor (
    doctor_id INTEGER PRIMARY KEY,
    doctor_Name VARCHAR2(50) NOT NULL,
    Specialization VARCHAR2(50),
    phone VARCHAR2(20),
    email VARCHAR2(50),
    salary NUMBER(10, 2),
    hire_Date DATE,
    department_id INTEGER,
    CONSTRAINT fk_doc_dept FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

CREATE TABLE Patient (
    patient_id INTEGER PRIMARY KEY,
    patient_name VARCHAR2(50) NOT NULL,
    gender VARCHAR2(10),
    birth_Date DATE,
    phone VARCHAR2(20),
    address VARCHAR2(50)
);

CREATE TABLE Medical_Record (
    record_id INTEGER PRIMARY KEY,
    created_Date DATE,
    blood_type VARCHAR2(5),
    allergies VARCHAR2(100),
    chronic_diseases VARCHAR2(100),
    patient_id INTEGER,
    CONSTRAINT fk_record_patient FOREIGN KEY (patient_id) REFERENCES Patient(patient_id)
);

CREATE TABLE Appointment (
    appointment_id INTEGER PRIMARY KEY,
    appointment_Date DATE,
    appointment_Time VARCHAR2(20),
    reason VARCHAR2(100),
    status VARCHAR2(20),
    patient_id INTEGER,
    doctor_id INTEGER,
    CONSTRAINT fk_app_patient FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    CONSTRAINT fk_app_doctor FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);

CREATE TABLE Medication (
    medication_id INTEGER PRIMARY KEY,
    medication_name VARCHAR2(50) NOT NULL,
    description VARCHAR2(100),
    cost NUMBER(10, 2),
    side_effects VARCHAR2(100)
);

CREATE TABLE Prescription (
    prescription_id INTEGER PRIMARY KEY,
    dosage VARCHAR2(50),
    frequency VARCHAR2(50),
    duration VARCHAR2(50)
);

CREATE TABLE PrescriptionMedication (
    id INTEGER PRIMARY KEY,
    prescription_id INTEGER,
    medication_id INTEGER,
    CONSTRAINT fk_pm_prescription FOREIGN KEY (prescription_id) REFERENCES Prescription(prescription_id),
    CONSTRAINT fk_pm_medication FOREIGN KEY (medication_id) REFERENCES Medication(medication_id)
);

INSERT INTO Department (department_id, department_Name, phone_Extension, location) 
VALUES (1, 'Cardiology', '101', 'Building A');

INSERT INTO Department (department_id, department_Name, phone_Extension, location) 
VALUES (2, 'Pediatrics', '102', 'Building B');

INSERT INTO Department (department_id, department_Name, phone_Extension, location) 
VALUES (3, 'Emergency', '103', 'Building C');
COMMIT;

INSERT INTO Doctor (doctor_id, doctor_Name, Specialization, phone, email, salary, hire_Date, department_id) 
VALUES (101, 'Dr. Ahmed', 'Cardiologist', '777123456', 'ahmed@hospital.com', 2500, TO_DATE('15-01-2023','DD-MM-YYYY'), 1);

INSERT INTO Doctor (doctor_id, doctor_Name, Specialization, phone, email, salary, hire_Date, department_id) 
VALUES (102, 'Dr. Fatima', 'Pediatrician', '777987654', 'fatima@hospital.com', 2200, TO_DATE('20-05-2022','DD-MM-YYYY'), 2);
COMMIT;

INSERT INTO Patient (patient_id, patient_name, gender, birth_Date, phone, address) 
VALUES (1, 'Mohammed Ali', 'Male', TO_DATE('10-05-1995','DD-MM-YYYY'), '733111222', 'Sana''a');

INSERT INTO Patient (patient_id, patient_name, gender, birth_Date, phone, address) 
VALUES (2, 'Aisha Khaled', 'Female', TO_DATE('12-08-2000','DD-MM-YYYY'), '733333444', 'Taiz');
COMMIT;

INSERT INTO Medical_Record (record_id, created_Date, blood_type, allergies, chronic_diseases, patient_id) 
VALUES (501, TO_DATE('01-10-2026','DD-MM-YYYY'), 'O+', 'Penicillin', 'None', 1);

INSERT INTO Medical_Record (record_id, created_Date, blood_type, allergies, chronic_diseases, patient_id) 
VALUES (502, TO_DATE('02-10-2026','DD-MM-YYYY'), 'A-', 'None', 'Asthma', 2);
COMMIT;

INSERT INTO Medication (medication_id, medication_name, description, cost, side_effects) 
VALUES (10, 'Aspirin', 'Blood thinner', 15.00, 'Stomach upset');

INSERT INTO Medication (medication_id, medication_name, description, cost, side_effects) 
VALUES (20, 'Inhaler', 'For asthma relief', 45.50, 'Dizziness');
COMMIT;

INSERT INTO Prescription (prescription_id, dosage, frequency, duration) 
VALUES (1001, '1 tablet', 'Once a day', '5 days');

INSERT INTO Prescription (prescription_id, dosage, frequency, duration) 
VALUES (1002, '2 puffs', 'As needed', '1 month');
COMMIT;

INSERT INTO Appointment (appointment_id, appointment_Date, appointment_Time, reason, status, patient_id, doctor_id) 
VALUES (901, TO_DATE('18-11-2026','DD-MM-YYYY'), '10:00 AM', 'Chest pain', 'Completed', 1, 101);

INSERT INTO Appointment (appointment_id, appointment_Date, appointment_Time, reason, status, patient_id, doctor_id) 
VALUES (902, TO_DATE('19-11-2026','DD-MM-YYYY'), '11:30 AM', 'Routine checkup', 'Scheduled', 2, 102);
COMMIT;

INSERT INTO PrescriptionMedication (id, prescription_id, medication_id) 
VALUES (1, 1001, 10);

INSERT INTO PrescriptionMedication (id, prescription_id, medication_id) 
VALUES (2, 1002, 20);
COMMIT;

select * from Department;
select * from Doctor;
select * from Patient;
select * from Medical_Record;
select * from Medication;
select * from Prescription;
select * from Appointment;

SELECT 
    a.appointment_id, 
    p.patient_name, 
    d.doctor_Name, 
    a.appointment_Date
FROM 
    Appointment a, 
    Patient p, 
    Doctor d
WHERE 
    a.patient_id = p.patient_id 
    AND a.doctor_id = d.doctor_id;
