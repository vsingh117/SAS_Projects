data logit;
set work.hsb2;
honcomp = (write >= 60);
run;

proc print data=logit(obs=10);run;

proc logistic data=logit descending;
model honcomp = female read science;
run;
