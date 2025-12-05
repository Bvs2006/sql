CREATE FUNCTION add_num(a NUMBER, b NUMBER) 
RETURN NUMBER IS
  c NUMBER;
BEGIN
  c := a + b;
  RETURN c;
END;
/

-- Test the function
SELECT add_num(1, 2) FROM dual;

