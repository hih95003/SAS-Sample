/*chi-square_test*/
PROC SQL;
Create table Prod_Area As
Select Origin, Type
From SASHELP.CARS;
Quit;

Proc Freq data=Prod_Area;
Tables Origin*Type/chisq;
Run;
