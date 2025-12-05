CREATE OR REPLACE FUNCTION b_gen(a VARCHAR, b VARCHAR) RETURN VARCHAR IS
  c VARCHAR(100);
BEGIN
  IF b = 'Female' THEN
    c := a || ' (F)';
  ELSE
    c := a || ' (M)';
  END IF;
  RETURN c;
END;
/
select b_gen('srujith','Female');