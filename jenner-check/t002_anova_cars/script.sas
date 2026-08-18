/*ANOVA*/
Proc SQL;
Create table AnovaData As
Select invoice, type, origin
From sashelp.cars;
Quit;

Proc ANOVA data=AnovaData;
Class type origin;
Model invoice = type origin;
Run;
quit;
