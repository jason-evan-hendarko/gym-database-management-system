--Fungsi “function”
CREATE OR REPLACE FUNCTION is_membership_active (
  p_join_date   DATE,
  p_duration    NUMBER
) RETURN VARCHAR2
IS
  v_exp_date DATE;
BEGIN
  v_exp_date := ADD_MONTHS(p_join_date, p_duration);

  IF SYSDATE <= v_exp_date THEN
    RETURN 'ACTIVE';
  ELSE
    RETURN 'EXPIRED';
  END IF;
END;
/