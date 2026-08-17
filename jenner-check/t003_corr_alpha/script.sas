/* Adapted from survey.sas (namrmino/NAST316_Project) — the Cronbach's
   alpha reliability section (PROC CORR ... ALPHA NOSIMPLE) run across
   the C1-C6 attitude scale item groups, exactly as the author defined
   them. Comment preserved from the source (Korean: "reliability
   analysis (cronbach's alpha)"). */

/*신뢰도 분석 (cronbach's alpha) [정체성형성]*/
proc corr data=survey alpha nosimple;
   var C1_1-C1_4;
run;

proc corr data=survey alpha nosimple;
   var C2_1-C2_3;
run;

proc corr data=survey alpha nosimple;
   var C3_1-C3_3;
run;

proc corr data=survey alpha nosimple;
   var C4_1-C4_3;
run;

proc corr data=survey alpha nosimple;
   var C5_1-C5_2;
run;

proc corr data=survey alpha nosimple;
   var C6_1-C6_5;
run;
