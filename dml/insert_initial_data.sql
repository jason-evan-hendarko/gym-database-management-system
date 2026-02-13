ALTER TABLE TRANSACTIONS MODIFY trans_date TIMESTAMP;
ALTER TABLE SCHEDULE MODIFY time_start TIMESTAMP;
ALTER TABLE SCHEDULE MODIFY time_end TIMESTAMP;
ALTER TABLE ATTENDANCE MODIFY attendance_date TIMESTAMP;

-- PAYMENT_METHOD: hanya dua metode
INSERT INTO PAYMENT_METHOD (method_id, method_name)
VALUES ('PM001', 'Cash');

INSERT INTO PAYMENT_METHOD (method_id, method_name)
VALUES ('PM002', 'QRIS');

-- MEMBERSHIP_PLAN: 1 bulan (100k), 3 bulan (250k), 6 bulan (550k)
INSERT INTO MEMBERSHIP_PLAN (plan_id, duration_months, fee)
VALUES ('MBP001', 1, 100000);

INSERT INTO MEMBERSHIP_PLAN (plan_id, duration_months, fee)
VALUES ('MBP002', 3, 250000);

INSERT INTO MEMBERSHIP_PLAN (plan_id, duration_months, fee)
VALUES ('MBP003', 6, 550000);

--
INSERT ALL
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB001', 'Ali', 'Saputra', 'M', TO_DATE('1990-05-10','YYYY-MM-DD'), 'Jl. Merdeka No.1', '081234567890')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB002', 'Budi', 'Suharto', 'M', TO_DATE('1985-08-12','YYYY-MM-DD'), 'Jl. Sudirman No.2', '081298765432')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB003', 'Chandra', 'Wijaya', 'M', TO_DATE('1995-11-23','YYYY-MM-DD'), 'Jl. Diponegoro No.3', '081112223333')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB004', 'Dewi', 'Anjani', 'F', TO_DATE('1992-07-15','YYYY-MM-DD'), 'Jl. Gatot Subroto No.4', '081223344556')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB005', 'Eko', 'Pratama', 'M', TO_DATE('1988-03-05','YYYY-MM-DD'), 'Jl. Pancasila No.5', '081334455667')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB006', 'Fajar', 'Hidayat', 'M', TO_DATE('1993-04-12','YYYY-MM-DD'), 'Jl. Kemuning No.6', '081345678901')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB007', 'Gita', 'Prameswari', 'F', TO_DATE('1996-06-23','YYYY-MM-DD'), 'Jl. Cempaka No.7', '081356789012')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB008', 'Hari', 'Santoso', 'M', TO_DATE('1991-09-05','YYYY-MM-DD'), 'Jl. Sakura No.8', '081367890123')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB009', 'Intan', 'Putri', 'F', TO_DATE('1994-11-19','YYYY-MM-DD'), 'Jl. Teratai No.9', '081378901234')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB010', 'Joko', 'Susilo', 'M', TO_DATE('1987-08-07','YYYY-MM-DD'), 'Jl. Anggrek No.10', '081389012345')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB011', 'Karina', 'Wijayanti', 'F', TO_DATE('1990-03-25','YYYY-MM-DD'), 'Jl. Dahlia No.11', '081390123456')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB012', 'Lukman', 'Hakim', 'M', TO_DATE('1992-12-01','YYYY-MM-DD'), 'Jl. Kenanga No.12', '081301234567')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB013', 'Maya', 'Sari', 'F', TO_DATE('1995-05-14','YYYY-MM-DD'), 'Jl. Kamboja No.13', '081312345678')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB014', 'Nanda', 'Prasetyo', 'M', TO_DATE('1989-01-30','YYYY-MM-DD'), 'Jl. Flamboyan No.14', '081323456789')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB015', 'Olivia', 'Adelina', 'F', TO_DATE('1997-07-16','YYYY-MM-DD'), 'Jl. Nusa Indah No.15', '081334567890')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB016', 'Pandu', 'Wicaksono', 'M', TO_DATE('1993-10-28','YYYY-MM-DD'), 'Jl. Anyelir No.16', '081345678902')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB017', 'Qorinah', 'Azizah', 'F', TO_DATE('1991-02-09','YYYY-MM-DD'), 'Jl. Sawo No.17', '081356789013')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB018', 'Rizky', 'Kurniawan', 'M', TO_DATE('1988-06-18','YYYY-MM-DD'), 'Jl. Nangka No.18', '081367890124')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB019', 'Sari', 'Utami', 'F', TO_DATE('1994-09-12','YYYY-MM-DD'), 'Jl. Rambutan No.19', '081378901235')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB020', 'Teguh', 'Hartono', 'M', TO_DATE('1986-03-04','YYYY-MM-DD'), 'Jl. Duku No.20', '081389012346')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB021', 'Ulya', 'Rahmah', 'F', TO_DATE('1992-07-21','YYYY-MM-DD'), 'Jl. Pisang No.21', '081390123457')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB022', 'Victor', 'Siregar', 'M', TO_DATE('1990-11-08','YYYY-MM-DD'), 'Jl. Pepaya No.22', '081301234568')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB023', 'Wulan', 'Sukmawati', 'F', TO_DATE('1996-12-27','YYYY-MM-DD'), 'Jl. Mangga No.23', '081312345679')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB024', 'Yusuf', 'Maulana', 'M', TO_DATE('1993-01-17','YYYY-MM-DD'), 'Jl. Jambu No.24', '081323456790')
  INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
    VALUES ('MB025', 'Zahra', 'Kusuma', 'F', TO_DATE('1995-04-02','YYYY-MM-DD'), 'Jl. Belimbing No.25', '081334567891')
SELECT * FROM DUAL;

-- Insert MEMBERSHIP data for the members
INSERT ALL
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS001', TO_DATE('2025-01-15','YYYY-MM-DD'), 'MB001', 'MBP002')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS002', TO_DATE('2025-01-10','YYYY-MM-DD'), 'MB002', 'MBP001')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS003', TO_DATE('2025-01-05','YYYY-MM-DD'), 'MB003', 'MBP003')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS004', TO_DATE('2025-01-20','YYYY-MM-DD'), 'MB004', 'MBP001')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS005', TO_DATE('2025-01-01','YYYY-MM-DD'), 'MB005', 'MBP002')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS006', TO_DATE('2025-02-01','YYYY-MM-DD'), 'MB006', 'MBP002')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS007', TO_DATE('2025-02-02','YYYY-MM-DD'), 'MB007', 'MBP001')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS008', TO_DATE('2025-02-03','YYYY-MM-DD'), 'MB008', 'MBP003')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS009', TO_DATE('2025-02-04','YYYY-MM-DD'), 'MB009', 'MBP002')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS010', TO_DATE('2025-02-05','YYYY-MM-DD'), 'MB010', 'MBP001')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS011', TO_DATE('2025-02-06','YYYY-MM-DD'), 'MB011', 'MBP003')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS012', TO_DATE('2025-02-07','YYYY-MM-DD'), 'MB012', 'MBP002')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS013', TO_DATE('2025-02-08','YYYY-MM-DD'), 'MB013', 'MBP001')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS014', TO_DATE('2025-02-09','YYYY-MM-DD'), 'MB014', 'MBP003')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS015', TO_DATE('2025-02-10','YYYY-MM-DD'), 'MB015', 'MBP002')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS016', TO_DATE('2025-02-11','YYYY-MM-DD'), 'MB016', 'MBP001')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS017', TO_DATE('2025-02-12','YYYY-MM-DD'), 'MB017', 'MBP003')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS018', TO_DATE('2025-02-13','YYYY-MM-DD'), 'MB018', 'MBP002')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS019', TO_DATE('2025-02-14','YYYY-MM-DD'), 'MB019', 'MBP001')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS020', TO_DATE('2025-02-15','YYYY-MM-DD'), 'MB020', 'MBP003')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS021', TO_DATE('2025-02-16','YYYY-MM-DD'), 'MB021', 'MBP002')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS022', TO_DATE('2025-02-17','YYYY-MM-DD'), 'MB022', 'MBP001')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS023', TO_DATE('2025-02-18','YYYY-MM-DD'), 'MB023', 'MBP003')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS024', TO_DATE('2025-02-19','YYYY-MM-DD'), 'MB024', 'MBP002')
  INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
    VALUES ('MS025', TO_DATE('2025-02-20','YYYY-MM-DD'), 'MB025', 'MBP001')
SELECT * FROM DUAL;

-- Insert TRANSACTIONS data for the membership payments
INSERT ALL
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR001', 'Membership Payment', TO_TIMESTAMP('2025-01-15 08:15:00','YYYY-MM-DD HH24:MI:SS'), 250000, 'MB001', 'PM001')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR002', 'Membership Payment', TO_TIMESTAMP('2025-01-10 09:00:00','YYYY-MM-DD HH24:MI:SS'), 100000, 'MB002', 'PM002')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR003', 'Membership Payment', TO_TIMESTAMP('2025-01-05 07:45:00','YYYY-MM-DD HH24:MI:SS'), 550000, 'MB003', 'PM001')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR004', 'Membership Payment', TO_TIMESTAMP('2025-01-20 10:30:00','YYYY-MM-DD HH24:MI:SS'), 100000, 'MB004', 'PM002')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR005', 'Membership Payment', TO_TIMESTAMP('2025-01-01 08:00:00','YYYY-MM-DD HH24:MI:SS'), 250000, 'MB005', 'PM001')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR006', 'Membership Payment', TO_TIMESTAMP('2025-02-01 08:00:00','YYYY-MM-DD HH24:MI:SS'), 250000, 'MB006', 'PM001')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR007', 'Membership Payment', TO_TIMESTAMP('2025-02-02 08:05:00','YYYY-MM-DD HH24:MI:SS'), 100000, 'MB007', 'PM002')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR008', 'Membership Payment', TO_TIMESTAMP('2025-02-03 08:10:00','YYYY-MM-DD HH24:MI:SS'), 550000, 'MB008', 'PM001')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR009', 'Membership Payment', TO_TIMESTAMP('2025-02-04 08:15:00','YYYY-MM-DD HH24:MI:SS'), 250000, 'MB009', 'PM002')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR010', 'Membership Payment', TO_TIMESTAMP('2025-02-05 08:20:00','YYYY-MM-DD HH24:MI:SS'), 100000, 'MB010', 'PM001')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR011', 'Membership Payment', TO_TIMESTAMP('2025-02-06 08:25:00','YYYY-MM-DD HH24:MI:SS'), 550000, 'MB011', 'PM002')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR012', 'Membership Payment', TO_TIMESTAMP('2025-02-07 08:30:00','YYYY-MM-DD HH24:MI:SS'), 250000, 'MB012', 'PM001')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR013', 'Membership Payment', TO_TIMESTAMP('2025-02-08 08:35:00','YYYY-MM-DD HH24:MI:SS'), 100000, 'MB013', 'PM002')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR014', 'Membership Payment', TO_TIMESTAMP('2025-02-09 08:40:00','YYYY-MM-DD HH24:MI:SS'), 550000, 'MB014', 'PM001')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR015', 'Membership Payment', TO_TIMESTAMP('2025-02-10 08:45:00','YYYY-MM-DD HH24:MI:SS'), 250000, 'MB015', 'PM002')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR016', 'Membership Payment', TO_TIMESTAMP('2025-02-11 08:50:00','YYYY-MM-DD HH24:MI:SS'), 100000, 'MB016', 'PM001')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR017', 'Membership Payment', TO_TIMESTAMP('2025-02-12 08:55:00','YYYY-MM-DD HH24:MI:SS'), 550000, 'MB017', 'PM002')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR018', 'Membership Payment', TO_TIMESTAMP('2025-02-13 09:00:00','YYYY-MM-DD HH24:MI:SS'), 250000, 'MB018', 'PM001')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR019', 'Membership Payment', TO_TIMESTAMP('2025-02-14 09:05:00','YYYY-MM-DD HH24:MI:SS'), 100000, 'MB019', 'PM002')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR020', 'Membership Payment', TO_TIMESTAMP('2025-02-15 09:10:00','YYYY-MM-DD HH24:MI:SS'), 550000, 'MB020', 'PM001')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR021', 'Membership Payment', TO_TIMESTAMP('2025-02-16 09:15:00','YYYY-MM-DD HH24:MI:SS'), 250000, 'MB021', 'PM002')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR022', 'Membership Payment', TO_TIMESTAMP('2025-02-17 09:20:00','YYYY-MM-DD HH24:MI:SS'), 100000, 'MB022', 'PM001')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR023', 'Membership Payment', TO_TIMESTAMP('2025-02-18 09:25:00','YYYY-MM-DD HH24:MI:SS'), 550000, 'MB023', 'PM002')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR024', 'Membership Payment', TO_TIMESTAMP('2025-02-19 09:30:00','YYYY-MM-DD HH24:MI:SS'), 250000, 'MB024', 'PM001')
  INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
    VALUES ('TR025', 'Membership Payment', TO_TIMESTAMP('2025-02-20 09:35:00','YYYY-MM-DD HH24:MI:SS'), 100000, 'MB025', 'PM002')
SELECT * FROM DUAL;

-- TRAINER: contoh 3 trainer
INSERT INTO TRAINER (trainer_id, fname, lname, gender, hire_date, status, termination_date, address, phone)
VALUES ('TR001', 'Andika', 'Sutanto', 'M', TO_DATE('2024-12-27','YYYY-MM-DD'), 'active', NULL, 'Jl. Veteran No.1', '081122233344');

INSERT INTO TRAINER (trainer_id, fname, lname, gender, hire_date, status, termination_date, address, phone)
VALUES ('TR002', 'Gracia', 'Sari', 'F', TO_DATE('2024-12-26','YYYY-MM-DD'), 'active', NULL, 'Jl. Mawar No.2', '081133344455');

INSERT INTO TRAINER (trainer_id, fname, lname, gender, hire_date, status, termination_date, address, phone)
VALUES ('TR003', 'Budi', 'Wijaya', 'M', TO_DATE('2024-12-29','YYYY-MM-DD'), 'active', NULL, 'Jl. Melati No.3', '081144455566');

-- TRAINER_SALARY_HISTORY: gaji awal saat hire
-- TR001: mulai gaji sejak 2024-12-27 (saat hire), gaji 5 juta
INSERT INTO TRAINER_SALARY_HISTORY (salary_id, salary_amount, start_date, end_date, TRAINER_trainer_id)
VALUES ('SAL001', 5000000, TO_DATE('2024-12-27','YYYY-MM-DD'), NULL, 'TR001');

-- TR002: mulai gaji sejak 2024-12-26 (saat hire), gaji 4.5 juta
INSERT INTO TRAINER_SALARY_HISTORY (salary_id, salary_amount, start_date, end_date, TRAINER_trainer_id)
VALUES ('SAL002', 4500000, TO_DATE('2024-12-26','YYYY-MM-DD'), NULL, 'TR002');

-- TR003: mulai gaji sejak 2024-12-29 (saat hire), gaji 4.2 juta
INSERT INTO TRAINER_SALARY_HISTORY (salary_id, salary_amount, start_date, end_date, TRAINER_trainer_id)
VALUES ('SAL004', 4200000, TO_DATE('2024-12-29','YYYY-MM-DD'), NULL, 'TR003');

-- Membership Renewal + Transactions (berdasarkan expiry date)
INSERT INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
VALUES ('TR026', 'Membership Renewal', TO_TIMESTAMP('2025-02-09 08:00:00','YYYY-MM-DD HH24:MI:SS'), 100000, 'MB002', 'PM001');

INSERT INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
VALUES ('MS026', TO_DATE('2025-02-09','YYYY-MM-DD'), 'MB002', 'MBP001');

INSERT INTO TRANSACTIONS (trans_id, trans_name, trans_date, amount, MEMBER_member_id, PAYMENT_METHOD_method_id)
VALUES ('TR027', 'Membership Renewal', TO_TIMESTAMP('2025-02-19 08:00:00','YYYY-MM-DD HH24:MI:SS'), 100000, 'MB004', 'PM002');

INSERT INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
VALUES ('MS027', TO_DATE('2025-02-19','YYYY-MM-DD'), 'MB004', 'MBP001');