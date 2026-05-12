--first query 
create or replace type timePeriod as object
	(startDate DATE, endDate DATE,
		member function precendes(timePeriod number) return Boolean,
		member function is_preceder_by(timePeriod number) return Boolean,	
		member function meets(timePeriod number) return Boolean,
		member function is_met_by(timePeriod number) return Boolean,
		member function overlaps_with(timePeriod number) return Boolean,
		member function is_overlapped(timePeriod number) return Boolean,
		member function starts(timePeriod number) return Boolean,
		member function is_started_by(timePeriod number) return Boolean,
		member function during(timePeriod number) return Boolean,
		member function contains(timePeriod number) return Boolean,
		member function finishes(timePeriod number) return Boolean,
		member function is_finished_by(timePeriod number) return Boolean,
		member function is_equal_to(timePeriod number) return Boolean,
		constructor function timePeriod (startDate DATE, endDate DATE) return self as result
		);
		/
--query1 query2
	CREATE OR REPLACE TYPE BODY timePeriod AS 
		CONSTRUCTOR FUNCTION timePeriod (startDate DATE, endDate DATE)
        return self as result IS
		BEGIN
            self.startDate := startDate;
            self.endDate := endDate;
        END;
		MEMBER FUNCTION precendes(timePeriod number) return boolean IS
            DECLARE
                X timePeriod;
                Y timePeriod;
			BEGIN
			IF (X.startDate<Y.startDate) THEN
				return TRUE;
			ELSE
				return FALSE;
            END IF;
			END precendes;
		MEMBER FUNCTION is_preceder_by (timePeriod number) return boolean IS
			BEGIN
			IF (X.startDate>Y.endDate) THEN
				return TRUE;
			ELSE 
				return FALSE;
            END if;
			END is_preceder_by;
		MEMBER FUNCTION meets (timePeriod number) return boolean IS
			BEGIN
			IF (X.endDate=Y.startDate) THEN
				return TRUE;
			ELSE 
				return FALSE;
            END IF;
			END meets;
		MEMBER FUNCTION is_met_by (timePeriod number) return boolean IS
			BEGIN
			IF (Y.startDate=X.endDate) THEN
				return TRUE;
			ELSE
				return FALSE;
            END IF;
			END is_met_by;
		MEMBER FUNCTION overlaps_with (timePeriod number) return boolean IS
			BEGIN
			IF (X.startDate<Y.endDate AND X.endDate>Y.startDate) THEN
				return TRUE;
			ELSE 
				return FALSE;
            END IF;
			END overlaps_with;
		MEMBER FUNCTION is_overlapped (timePeriod number) return boolean IS
			BEGIN 
			IF (Y.startDate<X.endDate) THEN
				return TRUE;
			ELSE 
				return FALSE;
            END IF;
			END is_overlapped;
		MEMBER FUNCTION starts (timePeriod number) return boolean IS 
			BEGIN 
			IF (X.startDate=Y.startDate AND X.endDate<Y.endDate) THEN
				return TRUE;
			ELSE
				return FALSE;
            END IF;
			END starts;
		MEMBER FUNCTION is_started_by (timePeriod number) return boolean IS
			BEGIN
			IF (Y.startDate=X.startDate AND Y.endDate>X.endDate) THEN
				return TRUE;
			ELSE
				return FALSE;
            END IF;
			END is_started_by;
		MEMBER FUNCTION during (timePeriod number) return boolean IS 
			BEGIN
			IF (X.startDate<Y.startDate AND X.endDate<Y.endDate) THEN
				return TRUE;
			ELSE
				return FALSE;
            END IF;
			END during;
		MEMBER FUNCTION contains (timePeriod number) return boolean IS
			BEGIN 	
			IF (Y.startDate>X.startDate AND Y.endDate>X.endDate) THEN
				return TRUE;
			ELSE
				return FALSE;
            END IF;
			END contains;
		MEMBER FUNCTION finishes (timePeriod number) return boolean IS 
			BEGIN
			IF (X.startDate<Y.startDate AND X.endDate=Y.endDate) THEN
				return TRUE;
			ELSE
				return FALSE;
            END IF;
			END finishes;
		MEMBER FUNCTION is_finished_by (timePeriod number) return boolean IS
			BEGIN
			IF (Y.startDate>X.startDate AND Y.endDate=X.endDate) THEN
				return TRUE;
			ELSE
				return FALSE;
            END IF;
			END is_finished_by;
		MEMBER FUNCTION is_equal_to (timePeriod number) return boolean IS
			BEGIN
			IF (X.startDate=Y.startDate AND X.endDate=Y.endDate) THEN
				return TRUE;
			ELSE
				return FALSE;
            END IF;
			END is_equal_to;
	END;
    /	
	--main program
	--query3
	declare 
		e1 DATE:= '10-12-2003';
		e2 DATE:= '23-10-2000';
		j DATE;
	begin 
		j := e1-e2;
		return j;
	end; 
	/
	--query4
	declare 
		q1 DATE:='06-05-1994';
		q2 DATE:='19-07-2006';
		k NUMBER;
	begin
		k:=q1+q2;
		return k;
	end;
	/
	--query5
	declare 
		s1 DATE:='26-09-2012';
		s2 DATE:='24-10-1999';
		c DATE;
	begin
		c := timePeriod(s1,s2);
		return c;
	end;
    /
END;