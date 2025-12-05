CREATE FUNCTION s_num(a NUMBER ) 
RETURN NUMBER IS
  c NUMBER;
BEGIN
  c := a*a;
  RETURN c;
END;
/

-- Test the function
SELECT s_num(4) FROM dual;



