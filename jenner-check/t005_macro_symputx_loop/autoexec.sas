/* cap input rows for the captured run */
options obs=100;

/* stand-in for the course's orion library: a few invented rows with the columns the script reads */
libname orion "%sysfunc(pathname(work))";

data orion.country;
  length Country $2 Country_Name $20;
  input Country $ Country_Name $20.;
  datalines;
AU Australia
CA Canada
DE Germany
IL Israel
US United States
;
run;

data orion.customer;
  length Customer_Name $20 Customer_Address $24 Country $2;
  input Customer_Name $ 1-20 Customer_Address $ 22-45 Country $ 47-48;
  datalines;
Cornelia Krahl       Hauptstr. 12             DE
Avishai Zerach       Dizengoff 8              IL
Kyle Boone           12 Elm Street            US
Mary Ann Lee         500 George Street        AU
Jon Blake            77 Maple Road            CA
;
run;
