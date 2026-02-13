--Fungsi "procedure"
CREATE OR REPLACE PROCEDURE add_new_member_with_membership (
  p_fname       VARCHAR2,
  p_lname       VARCHAR2,
  p_gender      CHAR,
  p_dob         DATE,
  p_address     VARCHAR2,
  p_phone       VARCHAR2,
  p_join_date   DATE,
  p_plan_id     VARCHAR2
)
IS
  v_member_id     VARCHAR2(10);
  v_membership_id VARCHAR2(10);
BEGIN
  -- Generate member ID
  v_member_id := 'MB' || LPAD(seq_member_id.NEXTVAL, 3, '0');

  -- Insert ke tabel MEMBER
  INSERT INTO MEMBER (member_id, fname, lname, gender, date_of_birth, address, phone)
  VALUES (v_member_id, p_fname, p_lname, p_gender, p_dob, p_address, p_phone);

  -- Generate membership ID
  v_membership_id := 'MS' || LPAD(seq_membership_id.NEXTVAL, 3, '0');

  -- Insert ke tabel MEMBERSHIP
  INSERT INTO MEMBERSHIP (mem_id, join_date, MEMBER_member_id, MEMBERSHIP_PLAN_plan_id)
  VALUES (v_membership_id, p_join_date, v_member_id, p_plan_id);

  COMMIT;
END;
/

BEGIN
  add_new_member_with_membership(
    'Joko', 'Widodo', 'F',
    TO_DATE('1996-07-20','YYYY-MM-DD'),
    'Jl. Dahlia No.6', '081345678912',
    TO_DATE('2025-07-08','YYYY-MM-DD'),
    'MBP001'
  );
END;
/