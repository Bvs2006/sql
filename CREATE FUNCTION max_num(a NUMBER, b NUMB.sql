CREATE FUNCTION max_num(a NUMBER, b NUMBER,c NUMBER) 
RETURN number IS
  
BEGIN
  if a>b and  a>c THEN
  return a;
  ELSif b>c and b>a then
  return b;
  elsif c>b and c>a then
  return c;
  end if;
END;
/

-- Test the function
SELECT max_num(1, 2,3) FROM dual;
