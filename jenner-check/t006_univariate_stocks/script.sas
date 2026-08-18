/*Univariate Procedure: Efficiency Analysis of stock relative return*/
PROC SQL;
Create table IBM As
Select date, close
From sashelp.stocks
Where stock = 'IBM'
order by date asc;
QUIT;

proc sgplot data=IBM;
scatter x=date y=close;
series x=Date y=close;
run;

/* daily log return via the DATA step LAG function
   (source used close(1) inside PROC SQL, which is not
   valid SAS -- SQL has no positional lag-by-row operator;
   LAG is the documented way to do this) */
data returnIBM;
set IBM;
prior_close = lag(close);
log_return = log(prior_close) - log(close);
if prior_close ne .;
keep date log_return;
run;

proc sgplot data=returnIBM;
scatter x=date y=log_return;
series x=date y=log_return;
run;

Proc Univariate data=returnIBM;
var log_return;
histogram log_return;
title 'return Histogram';
Run;

Proc univariate data=returnIBM;
var log_return;
qqplot log_return /normal(mu=est sigma=est) pctlminor;
title 'Return Q-Q Plot';
Run;
