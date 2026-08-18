/*t-test*/
PROC SQL;
Create table Male As
Select Sex AS Sex, Height
From SASHELP.CLASS
Where Sex = 'M';
QUIT;

PROC SQL;
Create table Female As
Select Sex AS Sex, Height
From SASHELP.CLASS
Where Sex = 'F';
QUIT;

/*combine Male and Female into one dataset*/
proc sql;
create table combined as
select * from Male
union all
select * from Female;
quit;

proc ttest data=combined;
class Sex;
var Height;
run;
