/* Adapted from 최종제출용/1조) 대학생 소비지출 실태.sas
   (namrmino/NAST316_Project) — the varimax-rotated PROC FACTOR call
   used in the group's final report, applied here to the C6
   consumption-orientation item set (5 items) from the same survey.
   Options (COV SIMPLE REORDER PLOT, OUTSTAT=) copied verbatim from the
   author's script. */

proc factor data=survey
	cov simple reorder plot
	outstat=outst_c6;
	var C6_1-C6_5;
run;
