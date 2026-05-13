CREATE DATABASE hopitals_db;
USE hopitals_db;


-- 1. Bảng Khoa (Departments)
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

-- 2. Bảng Bệnh nhân (Patients)
-- Lưu ý: Đề bài yêu cầu kết nối 3 bảng nên cần bảng này để định danh bệnh nhân
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100)
);

-- 3. Bảng Hóa đơn (Invoices) - Kết nối bệnh nhân và khoa
CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
); 

-- Chèn dữ liệu cho bảng Khoa
INSERT INTO Departments (Dept_ID, Dept_Name) VALUES 
(1, 'Nội'), 
(2, 'Ngoại');

-- Chèn dữ liệu cho bảng Bệnh nhân (Giả lập theo ID trong Invoices)
INSERT INTO Patients (Patient_ID, Patient_Name) VALUES 
(1, 'Nguyễn Văn A'),
(2, 'Trần Thị B'),
(3, 'Lê Văn C');

-- Chèn dữ liệu cho bảng Hóa đơn
INSERT INTO Invoices (Invoice_ID, Patient_ID, Dept_ID, Amount) VALUES 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00), 
(103, 3, 2, 1000.00);
-- DROP VIEW Department_Revenue_View;
CREATE VIEW Department_Revenue_View AS
SELECT d.Dept_Name, COUNT(p.Patient_ID) AS total_patient, SUM(i.Amount) AS total_amount FROM Departments d 
JOIN Invoices i ON i.Dept_ID = d.Dept_ID
JOIN Patients p ON p.Patient_ID = i.Patient_ID
GROUP BY d.Dept_Name;

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View
SET total_amount = 100000
WHERE d.Dept_Name = 102;