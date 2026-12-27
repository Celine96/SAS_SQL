/* cap input rows for the captured run */
options obs=100;

libname airline "%sysfunc(pathname(work))";

data airline.payrollmaster;
  length EmpID $6 Gender $1 JobCode $3;
  input EmpID $ Gender $ JobCode $ Salary DateOfBirth : date9.;
  format DateOfBirth date9.;
  datalines;
E1001 M FA1 41000 14FEB1985
E1002 F FA2 47500 03MAR1980
E1003 F FA3 52000 21FEB1976
E1004 M NA1 61000 11JUL1982
E1005 F NA2 68000 30SEP1979
E1006 M PT1 95000 05FEB1971
E1007 M PT2 99000 18NOV1968
E1008 F PT3 120500 25FEB1965
E1009 F FA1 40500 09AUG1990
E1010 M FA1 42000 12DEC1988
;
run;

data airline.staffmaster;
  length EmpID $6 LastName FirstName $12 City $12 State $2;
  input EmpID $ LastName $ FirstName $ City $ State $;
  datalines;
E1001 Alvarez Carlos Brooklyn NY
E1002 Bennett Dana Boston MA
E1003 Chu Mei Albany NY
E1004 Dubois Paul Newark NJ
E1005 Evans Rita Buffalo NY
E1006 Fischer Hans Queens NY
E1007 Gomez Luis Miami FL
E1008 Hart Nora Stamford CT
E1009 Ito Yuki Boston MA
E1010 Jones Ben Albany NY
;
run;

/* work.fa: flight attendants, as the course exercise builds it */
data work.fa;
  set airline.staffmaster(keep=EmpID LastName FirstName);
  where EmpID in ('E1001','E1002','E1003','E1009','E1010');
run;

data airline.flightschedule;
  input EmpID $ FlightNumber $;
  datalines;
E1001 821
E1002 271
E1003 219
;
run;
