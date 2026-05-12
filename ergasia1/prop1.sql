CREATE OR REPLACE PROCEDURE pro_query_1 AS 
CURSOR cursor_emp_sal IS 
	SELECT EMPNO,SAL
	FROM EMP;
sal_all NUMBER;
BEGIN
	FOR item IN cursor_emp_sal LOOP
		sal_all:=sal_fun(item.SAL);
		INSERT INTO BONUS VALUES(item.EMPNO,item.EMPNO,sal_all);
	END LOOP;
END;
		
	
