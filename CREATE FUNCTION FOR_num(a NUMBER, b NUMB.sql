CREATE FUNCTION FOR_num(a NUMBER, b NUMBER) 
RETURN BOOLEAN IS
  
BEGIN
  if mod(a,b)=0 THEN
  return true;
  ELSE
  return false;
  end if;
END;
/

-- Test the function
SELECT f_num(1, 2) FROM dual;
