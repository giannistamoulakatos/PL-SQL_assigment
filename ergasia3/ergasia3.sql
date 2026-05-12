CREATE OR REPLACE PACKAGE pack_procedure AS
	
		PROCEDURE fold;
		PROCEDURE unfold;
		
		END pack_procedure;
	
	
create or replace package body pack_procedure as
	
		-- procedure fold
		procedure fold is 
		
		s boolean;
		
		cursor cur_time1 is
			select num1,timePeriod
			from table_data
		for update;
		
		cursor cur_time2 is 
			select num1,timePeriod
			from table_data 
		for update;
		
		begin 
			stime := dbms_ultility_.get_cpu_time; -- αρχή χρονομέτρησης διεργασίας
			
			for s1 in cur_time1 and s2 in cur_time2 loop
					if(s1.num1 = s2.num1) then
					
					    -- συνένωση των δύο timepriod
						z:= s1.timePeriod.overlaps_with(s1.timePeriod)
						d:= s2.timePeriod.is_overlaped(s2.timePeriod)
					
					--overlaps
					if (z = true) then
					
						insert into table_data values(s1.num1,timePeriod(s1.timePeriod.startDate,s2.timePeriod.endDate);
						delete from table_data where current of cur_time1;
						delete from table_data where current of cur_time2;
						counter=counter+1;
						exit;
					
					-- is_overlaped
					elsif (d = true) then 
					
						insert into table_data values(s1.num1,timePeriod(s2.timePeriod.startDate,s1.timePeriod.endDate);
						delete from table_data where current of cur_time1;
						delete from table_data where current of cur_time2;
						counter=counter+1;
						exit;
					
					end if;
				end loop;
			end; 
			
			etime := dbms_ultility_.get_cpu_time; --τέλος χρονομέτρησης
			dbms_output.put_line('procedure time: '||(stime-etime)||'ms') --εμφάνιση χρόνου πρώτης διεργασίας
			execute immediate 'select count(distinct num) from table_data' into count1
			dbms_output.put_line('the id mun:'|| count1) -- εκτύπωση των αριθμών id 
			dbms_output.put_line('new timeperiods= ' || counter) -- αριθμός συνενώσεων timeperiod
			
			-- procedure unfold 
			procedure unfold is 
			
			r date;
			d date;
			
			t number;
			k number;
				
			
			begin 
			
				cursor cur_time3 is 
					select num2,timePeriod
					from table_data 
				for update;
				
				stime2 := dbms_ultility_.get_cpu_time;  --Αρχή χρονομέτρισης δεύτερης διεργασίας
			
				for
					
					insert into table (idp,dt) values (cur_time3.num2,d);
					d = d+1;
				end loop;
			end;
			
			etime2 := dbms_ultility_.get_cpu_time; -- τέλος χρονομέτρισης δεύτερης διεργασίας
			
			dbms_output.put_line('procedure time: '||(stime2-etime2)||'ms') --εμφάνιση χρόνου δεύτερης διεργασίας
			
			end unfold;
	end pack_procedure;
	
			
				
			