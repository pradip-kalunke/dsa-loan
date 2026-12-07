CREATE DATABASE IF NOT EXISTS dsa_loan_db;
USE dsa_loan_db;
DROP TABLE IF EXISTS loan_leads;
CREATE TABLE loan_leads (
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 applicant_name VARCHAR(100) NOT NULL,
 email VARCHAR(255) NOT NULL UNIQUE,
 mobile VARCHAR(10) NOT NULL,
 loan_type VARCHAR(60) NOT NULL,
 requested_amount DECIMAL(15,2) NOT NULL,
 city VARCHAR(80) NOT NULL,
 employment_type VARCHAR(60) NOT NULL,
 dsa_name VARCHAR(100) NOT NULL,
 status VARCHAR(40) NOT NULL DEFAULT 'NEW',
 remarks VARCHAR(1000),
 created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO loan_leads(applicant_name,email,mobile,loan_type,requested_amount,city,employment_type,dsa_name,status,remarks) VALUES
('Aarav Sharma','aarav.sharma@example.com','9876543210','Home Loan',4500000,'Pune','Salaried','Pradip','IN_PROGRESS','Salary slips received; property papers pending'),
('Sneha Patil','sneha.patil@example.com','9876543211','Personal Loan',350000,'Pune','Salaried','Pradip','CONTACTED','Initial eligibility discussion completed'),
('Rohan Deshmukh','rohan.d@example.com','9876543212','Business Loan',1200000,'Nashik','Business Owner','Neha','DOCUMENTS_PENDING','Bank statement requested'),
('Priya Kulkarni','priya.k@example.com','9876543213','Education Loan',850000,'Mumbai','Salaried','Neha','NEW','New enquiry from website'),
('Vikram Joshi','vikram.j@example.com','9876543214','Car Loan',900000,'Pimpri-Chinchwad','Salaried','Pradip','APPROVED','Approval received; disbursement awaited'),
('Meera Shah','meera.shah@example.com','9876543215','Loan Against Property',2800000,'Pune','Self Employed','Amit','REJECTED','Sample record: lender declined application');
