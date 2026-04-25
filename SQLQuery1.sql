CREATE DATABASE DentalManagement;
GO
USE DentalManagement;
GO
CREATE TABLE users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    username NVARCHAR(50) NOT NULL UNIQUE,
    password NVARCHAR(255) NOT NULL,
    full_name NVARCHAR(100),
    role NVARCHAR(20) NOT NULL,
    status INT DEFAULT 1,
    created_at DATETIME DEFAULT GETDATE(),
    staff_id INT NULL,
    doctor_id INT NULL
);
CREATE TABLE doctors (
    doctor_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    specialty NVARCHAR(100),
    phone NVARCHAR(15),
    email NVARCHAR(100),
    status NVARCHAR(20) DEFAULT N'Hoạt động'
);
CREATE TABLE staffs (
    staff_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(100),
    position NVARCHAR(50),
    phone NVARCHAR(20),
    email NVARCHAR(100),
    status NVARCHAR(20) DEFAULT N'active'
);
CREATE TABLE patients (
    patient_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    gender NVARCHAR(10),
    dob DATE,
    phone NVARCHAR(15) UNIQUE,
    address NVARCHAR(255),
    created_at DATETIME DEFAULT GETDATE(),
    status NVARCHAR(20) DEFAULT N'Hoạt động'
);
CREATE TABLE services (
    service_id INT IDENTITY(1,1) PRIMARY KEY,
    service_name NVARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description NVARCHAR(MAX)
);
CREATE TABLE appointment_requests (
    request_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(15) NOT NULL,
    email NVARCHAR(100),
    gender NVARCHAR(10),
    dob DATE,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    source NVARCHAR(20),
    note NVARCHAR(MAX),
    status NVARCHAR(30),
    created_at DATETIME DEFAULT GETDATE(),
    doctor_id INT NULL,
    service_id INT NULL
);
CREATE TABLE appointments (
    appointment_id INT IDENTITY(1,1) PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    service_id INT NULL,
    request_id INT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status NVARCHAR(20) DEFAULT N'Đang khám'
);
CREATE TABLE medical_records (
    record_id INT IDENTITY(1,1) PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_id INT NULL,
    visit_date DATE NOT NULL,
    symptoms NVARCHAR(MAX),
    diagnosis NVARCHAR(MAX),
    treatment_plan NVARCHAR(MAX),
    notes NVARCHAR(MAX),
    status NVARCHAR(20),
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE()
);
CREATE TABLE medical_services (
    id INT IDENTITY(1,1) PRIMARY KEY,
    record_id INT,
    service_id INT,
    quantity INT DEFAULT 1
);
CREATE TABLE medicines (
    medicine_id INT IDENTITY(1,1) PRIMARY KEY,
    medicine_name NVARCHAR(100) NOT NULL,
    unit NVARCHAR(50),
    price DECIMAL(10,2),
    description NVARCHAR(MAX),
    stock INT DEFAULT 0
);
CREATE TABLE prescriptions (
    prescription_id INT IDENTITY(1,1) PRIMARY KEY,
    record_id INT NOT NULL,
    created_at DATETIME DEFAULT GETDATE()
);
CREATE TABLE prescription_items (
    item_id INT IDENTITY(1,1) PRIMARY KEY,
    prescription_id INT NOT NULL,
    medicine_id INT NOT NULL,
    dosage NVARCHAR(100),
    frequency NVARCHAR(100),
    duration NVARCHAR(50),
    quantity INT DEFAULT 1
);
CREATE TABLE invoices (
    invoice_id INT IDENTITY(1,1) PRIMARY KEY,
    patient_id INT NOT NULL,
    total_amount DECIMAL(10,2),
    invoice_date DATE DEFAULT GETDATE(),
    status NVARCHAR(30),
    record_id INT
);
CREATE TABLE invoice_details (
    id INT IDENTITY(1,1) PRIMARY KEY,
    invoice_id INT NOT NULL,
    service_id INT NOT NULL,
    quantity INT DEFAULT 1,
    price DECIMAL(10,2)
);
CREATE TABLE payments (
    payment_id INT IDENTITY(1,1) PRIMARY KEY,
    invoice_id INT NOT NULL,
    payment_date DATE DEFAULT GETDATE(),
    payment_method NVARCHAR(20),
    amount DECIMAL(10,2)
);
ALTER TABLE appointments
ADD CONSTRAINT FK_appointments_patient FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    CONSTRAINT FK_appointments_doctor FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    CONSTRAINT FK_appointments_request FOREIGN KEY (request_id) REFERENCES appointment_requests(request_id),
    CONSTRAINT FK_appointments_service FOREIGN KEY (service_id) REFERENCES services(service_id);

ALTER TABLE appointment_requests
ADD CONSTRAINT FK_req_doctor FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    CONSTRAINT FK_req_service FOREIGN KEY (service_id) REFERENCES services(service_id);

ALTER TABLE medical_records
ADD CONSTRAINT FK_medical_patient FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    CONSTRAINT FK_medical_doctor FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    CONSTRAINT FK_medical_appointment FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id);

ALTER TABLE medical_services
ADD CONSTRAINT FK_medical_service_record FOREIGN KEY (record_id) REFERENCES medical_records(record_id),
    CONSTRAINT FK_medical_service_service FOREIGN KEY (service_id) REFERENCES services(service_id);

ALTER TABLE invoices
ADD CONSTRAINT FK_invoice_patient FOREIGN KEY (patient_id) REFERENCES patients(patient_id);

ALTER TABLE invoice_details
ADD CONSTRAINT FK_invoice_detail_invoice FOREIGN KEY (invoice_id) REFERENCES invoices(invoice_id),
    CONSTRAINT FK_invoice_detail_service FOREIGN KEY (service_id) REFERENCES services(service_id);

ALTER TABLE payments
ADD CONSTRAINT FK_payment_invoice FOREIGN KEY (invoice_id) REFERENCES invoices(invoice_id);

ALTER TABLE prescriptions
ADD CONSTRAINT FK_prescription_record FOREIGN KEY (record_id) REFERENCES medical_records(record_id);

ALTER TABLE prescription_items
ADD CONSTRAINT FK_prescription_item_prescription FOREIGN KEY (prescription_id) REFERENCES prescriptions(prescription_id),
    CONSTRAINT FK_prescription_item_medicine FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id);
