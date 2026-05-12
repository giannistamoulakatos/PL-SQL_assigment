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