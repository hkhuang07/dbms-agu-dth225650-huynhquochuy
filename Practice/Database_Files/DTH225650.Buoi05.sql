--Buổi 5 Họ tên: Huỳnh Quốc Huy	MSSV: DTH225650
--1. Tạo cơ sở dữ liệu và các bảng
CREATE DATABASE BILLS;
GO

USE BILLS;
GO

CREATE TABLE BILLS (
    NAME NVARCHAR(30) NOT NULL,
    AMOUNT DECIMAL(10,2),
    ACCOUNT_ID INT NOT NULL
);

CREATE TABLE BANK_ACCOUNTS (
    ACCOUNT_ID INT NOT NULL,
    TYPE NVARCHAR(30),
    BALANCE DECIMAL(10,2),
    BANK NVARCHAR(30)
);

CREATE TABLE COMPANY (
    NAME NVARCHAR(30) NOT NULL,
    ADDRESS NVARCHAR(50),
    CITY NVARCHAR(30),
    STATE NVARCHAR(2)
);

--2 Chèn dữ liệu mẫu
INSERT INTO BILLS VALUES ('Phone Company', 125, 1);

INSERT INTO COMPANY (NAME, ADDRESS, CITY, STATE) VALUES
('Phone Company', '123 Telecom St', 'New York', 'NY'),
('Electric Company', '456 Power Rd', 'Los Angeles', 'CA'),
('Water Company', '789 Aqua Blvd', 'Chicago', 'IL'),
('Internet Corp', '321 Web Ave', 'Houston', 'TX'),
('Credit Card Co', '654 Credit Ln', 'Phoenix', 'AZ'),
('Insurance Inc', '987 Secure Dr', 'Philadelphia', 'PA'),
('Streaming Service', '111 Movie St', 'San Diego', 'CA'),
('Mobile Service', '222 Cell Way', 'Dallas', 'TX'),
('Gas Company', '333 Heat Ave', 'San Jose', 'CA'),
('Retail Corp', '444 Shop St', 'Austin', 'TX');

INSERT INTO BANK_ACCOUNTS (ACCOUNT_ID, TYPE, BALANCE, BANK) VALUES
(1, 'Checking', 1200.00, 'Bank of America'),
(2, 'Savings', 3500.00, 'Wells Fargo'),
(3, 'Credit', -500.00, 'Chase'),
(4, 'Credit', -1500.00, 'Citi Bank'),
(5, 'Checking', 800.00, 'Capital One'),
(6, 'Savings', 4200.00, 'TD Bank'),
(7, 'Checking', 650.00, 'US Bank'),
(8, 'Credit', -200.00, 'American Express'),
(9, 'Savings', 1900.00, 'PNC Bank'),
(10, 'Checking', 1050.00, 'HSBC');

INSERT INTO BILLS (NAME, AMOUNT, ACCOUNT_ID) VALUES
('Phone Company', 125.00, 1),
('Electric Company', 200.00, 2),
('Water Company', 80.50, 3),
('Internet Corp', 95.75, 4),
('Credit Card Co', 150.25, 4),
('Insurance Inc', 300.00, 5),
('Streaming Service', 15.99, 6),
('Mobile Service', 50.00, 7),
('Gas Company', 60.00, 8),
('Retail Corp', 230.00, 9);

--3. Tạo View đơn giản
CREATE VIEW DEBTS AS
SELECT * FROM BILLS;

--4. Tạo View có điều kiện (lọc)
CREATE VIEW CREDITCARD_DEBTS AS
SELECT * FROM DEBTS
WHERE ACCOUNT_ID = 4;

--5. Tạo View chọn một số cột và đổi tên cột
CREATE VIEW COMPANY_INFO AS
SELECT NAME, STATE FROM COMPANY;

--6. Tạo View ghép chuỗi 
CREATE VIEW ENVELOPE AS
SELECT 
    NAME AS COMPANY, 
    ADDRESS + ' ' + CITY + ', ' + STATE AS MAILING_ADDRESS
FROM COMPANY;

--7 Tạo View có tính toán (JOIN + GROUP BY)
CREATE VIEW EXAMPLE AS
SELECT 
    COMPANY.STATE, 
    COUNT(*) AS TOTAL_BILLS, 
    SUM(BILLS.AMOUNT) AS TOTAL_AMOUNT
FROM BILLS
JOIN COMPANY ON BILLS.NAME = COMPANY.NAME
GROUP BY COMPANY.STATE;

--8. Tạo View có phép tính giá trị mới
CREATE VIEW LATE_PAYMENT AS
SELECT 
    BILLS.NAME, 
    BILLS.AMOUNT * 1.10 AS NEW_TOTAL, 
    BANK_ACCOUNTS.TYPE AS ACCOUNT_TYPE
FROM BILLS
JOIN BANK_ACCOUNTS ON BILLS.ACCOUNT_ID = BANK_ACCOUNTS.ACCOUNT_ID;

--9. Thác tác UPDATE, DELETE qua View
-- Tạo view để cập nhật
CREATE VIEW LATE_PAYMENT_UPDATE AS
SELECT * FROM BILLS;

-- Cập nhật tăng 10%
UPDATE LATE_PAYMENT_UPDATE
SET AMOUNT = AMOUNT * 1.10;

-- Xoá bản ghi
DELETE FROM LATE_PAYMENT_UPDATE
WHERE ACCOUNT_ID = 4;

--10. Tạo Index(chỉ mục) để tối ưu truy vấn
-- Tạo chỉ mục trên ACCOUNT_ID của bảng BILLS
CREATE INDEX idx_account_id ON BILLS(ACCOUNT_ID);

-- Tạo chỉ mục trên STATE của COMPANY
CREATE INDEX idx_state ON COMPANY(STATE);

