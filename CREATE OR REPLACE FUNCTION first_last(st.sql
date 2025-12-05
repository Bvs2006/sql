CREATE OR REPLACE FUNCTION first_last(str IN VARCHAR2) RETURN VARCHAR2 IS
  new_string VARCHAR2(10);
BEGIN
  IF LENGTH(str) >= 2 THEN
    new_string := SUBSTR(str, 1, 1) || SUBSTR(str, -1, 1);
  ELSE
    new_string := str;  -- If string is 1 character or empty, return as is
  END IF;
  RETURN new_string;
END;
/
