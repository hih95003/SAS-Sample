/*Correlation*/
PROC SQL;
Create table Engine As
Select Invoice, EngineSize
From SASHELP.CARS;
QUIT;

Proc Corr data=Engine pearson spearman kendall;
Var Invoice EngineSize;
Run;
