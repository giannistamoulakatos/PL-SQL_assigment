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