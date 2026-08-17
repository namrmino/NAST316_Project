/* Adapted from survey.sas (namrmino/NAST316_Project) — the C1 scale
   reduction section: a manual mean composite (DATA step), single-factor
   PROC FACTOR on the same items, then PROC REG checking how closely the
   extracted factor score tracks the manual mean. Logic and comments
   (including the author's R^2 note) copied verbatim. */

/*C1의 단일화 검증 [정체성형성]*/
/*단일화 (평균)*/
DATA SURVEY;
SET SURVEY;
MEAN1 = (C1_1+C1_2+C1_3+C1_4)/4;
RUN;
/*단일화 (요인)*/
PROC FACTOR DATA = SURVEY OUT = FACTOR1
NFACTORS = 1;
VAR C1_1 C1_2 C1_3 C1_4;
RUN;
/*평균과 요인의 비교*/ /*R^2 =0.9757*/
PROC REG DATA = FACTOR1;
MODEL MEAN1 = FACTOR1;
quit;
