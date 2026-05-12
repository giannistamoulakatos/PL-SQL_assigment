CREATE OR REPLACE FUNCTION sal_fun(x IN NUMBER)
RETURN NUMBER AS
	CURSOR cursor_sal IS 
		SELECT LOSAL,HISAL,GRADE
		FROM SALGRADE;
sal_rate NUMBER;
    BEGIN 
	FOR item IN cursor_sal LOOP
	IF (x >= item.LOSAL AND x <= item.HISAL) ΤΗΕΝ 
		IF item.GRADE = 1 THEN 
			sal_rate:= x * 0.2;
		ELSIF item.GRADE = 2 THEN
			sal_rate:= x * 0.15;
		ELSIF item.GRADE = 3 THEN
			sal_rate:= x * 0.12;
		ELSIF item.GRADE = 4 THEN
			sal_rate:= x * 0.1;
		ELSIF item.GRADE = 5 THEN
			sal_rate:= x * 0.02;
		END IF;
	END IF ;
	END LOOP;
	RETURN x;
	END sal_fun;
		
			
 