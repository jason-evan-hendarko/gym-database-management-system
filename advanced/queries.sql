--Implementasi Query (1)
SELECT member_id, fname || ' ' || lname AS full_name, COUNT(attendance_id) AS total_attendance
FROM member
JOIN attendance
ON member_id = member_member_id
GROUP BY member_id, fname, lname
ORDER BY total_attendance DESC;

--Implementasi Query (2)
CREATE VIEW membership_view AS
SELECT 
    fname || ' ' || lname AS full_name,
    mem_id,
    join_date,
    duration_months,
    ADD_MONTHS(join_date, duration_months) AS exp_date
FROM member
JOIN membership
ON member_id = member_member_id
JOIN membership_plan
ON membership_plan_plan_id = plan_id;

SELECT full_name, mem_id, join_date, duration_months, exp_date FROM membership_view;

--Implementasi Query (3)
CREATE SEQUENCE seq_member_id
START WITH 26
INCREMENT BY 1
NOCACHE;

INSERT INTO MEMBER (
  member_id, fname, lname, gender, date_of_birth, address, phone
) VALUES (
  'MB' || LPAD(seq_member_id.NEXTVAL, 3, '0'),  -- hasil: MB026, MB027, ...
  'Putri', 'Maharani', 'F',
  TO_DATE('1996-07-20', 'YYYY-MM-DD'),
  'Jl. Dahlia No.6', '081345678912'
);

CREATE SEQUENCE seq_membership_id
START WITH 28
INCREMENT BY 1
NOCACHE;

INSERT INTO MEMBERSHIP (
  mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id
) VALUES (
  'MS' || LPAD(seq_membership_id.NEXTVAL, 3, '0'),  -- hasil: MS028
  TO_DATE('2025-07-08', 'YYYY-MM-DD'),              -- tanggal daftar hari ini
  'MB026',
  'MBP001'
);

SELECT 
  member_member_id,
  join_date,
  duration_months,
  is_membership_active(join_date, duration_months) AS status
FROM membership
JOIN membership_plan ON membership_plan_plan_id = plan_id;