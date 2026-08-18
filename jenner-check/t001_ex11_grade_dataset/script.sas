/***** SAS Programming Ch1: sample dataset creation *****/
data  ex11;
input  subject $ gender $ math1 math2;
sum = math1 + math2;
ave = mean(math1,math2);
if  ave>=80  then  grade="A";
else  if  ave>= 70  then grade= "B";
else  if  ave>= 60  then grade= "C";
else  grade = "F";
label  subject="Student ID"  gender="Gender"
   math1="Math1"  math2="Math2"
   sum="Total"   ave="Average"
   grade="Grade" ;
cards;
s002  m  89  68
s003  m  69  77
s004  f  54  68
s009  f  78  91
s012  f  91  96
s013  m  63  44
k021  m  80  80
k023  f  56  61
k024  m  72  79
k026  f  89  89
s103  m  91 100
s106  m  90  98
;
run ;

title  "Example ex11";
proc  print  data=ex11 ;
run;
title  "Sorted by the grade" ;
proc  sort  data=ex11  ;
  by  grade;
run;
proc  print  data=ex11 label;
run;

title  "Math1 score summary" ;
proc  means  data= ex11;
var math1;
class  gender ;
run ;
