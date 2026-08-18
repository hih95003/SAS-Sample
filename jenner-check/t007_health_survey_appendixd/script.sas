/***** Appendix D: health dataset creation, plus format catalog *****/
data health;
input  id $  age  gender height	weight	sleeping  smoking  nsmoking;
cards;
s001        20     1      162	  50	   7	   0	     0
s002 	    20 	   0	    .	   .	   7	   0	     0
s003	    20	   0 	  178	  74	   4	   1	    10
s004   	    20	   1	  165	  66	   5	   1	     5
s005	    20     0	  173	  85	   8	   1	     7
s006	    21	   1	  170	  65	   8       0	     0
s007	    21	   0	  180	  78	   5	   1	     5
s008  	    23	   0	  181	  75	   7	   1	     3
s009 	    23     1	  166	  54	   6	   0	     0
s010	    20     0	  175	  59	   8	   0	     0
s011	    21     0	  174	  65	   8	   0	     7
s012	    21 	   1	  155	  47	   6	   1	     5
s013	    21 	   0	  166	  57	   8	   1	     3
s014	    20	   1	    .	   .	   6	   0	     0
s015	    23     0	  165	  60	   6	   1	    10
k021	    20     0	    .	  75	   8	   0	     0
k022	    21	   0	  167	  68	   9	   0	     0
k023	    21	   1	  160	  50	   7	   0	     0
k024	    23	   0	  170	  78	   6	   1	     3
b025	    25	   0	  171	  45	   5	   1	    15
k026	    22	   1	  159	  53	   6	   1	     5
s103	    41     0	  172	  80	   5	   1	    40
s104	    29	   0	  177	  69	   7	   0	     0
s105	    30     0	  166	  58	   5	   1	    20
s106	    31	   0	  169	  57	   6	   1	    30
;
run;

/*** Build a format catalog and assign it to the health dataset ***/
proc  format ;
value  genderfmt  0="Male"         1="Female" ;
value  smkfmt   0="Non-smoker"  1="Smoker" ;
run;

data  health ;
 set  health;
 label  age="Age"  gender="Gender"  height= "Height"  weight="Weight"
        sleeping= "Sleep hours"        smoking="Smoking history"
        nsmoking= "Cigarettes per day" ;
format  gender   genderfmt.  ;
format  smoking  smkfmt.  ;
 run;

title  "health data" ;
proc  print  data=health  label;
run;
title;

/***** Appendix D.2: survey dataset creation and format catalog *****/
data  survey;
input  pin $  area $  ctime  money  sc  career ;
label  pin="Student ID"   area="Area"   ctime="Commute time"
       money="Allowance"   sc="Satisfaction"   career="Career plan"  ;
informat  money  comma.  ;
format    money  dollar8.  ;
cards;
s001    Tokyo          60   1000       1       1
s002    Saitama        90     300       1       2
s003    Tokyo          70   3000       1       2
s004    Kanagawa       65   5000       1       1
s005    Tokyo           5     300       4       1
s006    Tokyo          15   3000       5       2
s007    Chiba          30  10000       5       4
s008    Kanagawa       80  15000       5       4
s009    Other         105   2000       3       1
s010    Saitama        55   5000       4       1
s011    Saitama        60  20000       3       4
s012    Gunma         100   8000       1       1
s013    Tochigi       100   3000       3       4
s014    Other          90  13000       2       1
s015    Tokyo          50     500       1       1
k021    Tokyo          40   5000       2       2
k022    Tokyo          45   5000       4       2
k023    Tochigi       105  13000       3       4
k024    Chiba          60  10000       1       1
k025    Other          90   2000       3       1
k026    Tokyo          30   4000       4       2
s103    Kanagawa       45  20000       2       3
s104    Kanagawa       35  30000       3       4
s105    Saitama        60  45000       4       1
s106    Tokyo          10   5000       2       2
;
run;

proc  format ;
value  scfmt 1="Very satisfied"  2="Satisfied" 3="Neutral" 4="Unsatisfied" 5="Very unsatisfied" ;
value  careerfmt 1="Employment"  2="Further study" 3="Teaching" 4="Other" ;
run;

data survey;
 set survey;
 format sc scfmt.  career  careerfmt. ;
run;

title "student survey";
proc print data=survey  label;
run;
title;
