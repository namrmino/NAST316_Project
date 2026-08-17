/* Adapted from survey.sas (namrmino/NAST316_Project) — the ANOVA-with-
   Tukey section. The author extracts a single-factor score (PROC
   FACTOR) for the C1 identity-formation scale, then tests it against
   each demographic CLASS variable with PROC GLM + MEANS/TUKEY. Comment
   preserved from the source (Korean: "variance analysis (with tukey)").
   Only F1 (sex) is run here to keep the bundle small; the technique is
   identical for F2-F6 in the original script. */

DATA SURVEY;
SET SURVEY;
MEAN1 = (C1_1+C1_2+C1_3+C1_4)/4;
RUN;

PROC FACTOR DATA = SURVEY OUT = FACTOR1
NFACTORS = 1;
VAR C1_1 C1_2 C1_3 C1_4;
RUN;

/*분산분석 (with tukey)*/
PROC GLM DATA = FACTOR1;
   CLASS F1;
   MODEL MEAN1 = F1;
   MEANS F1/ TUKEY;
RUN;
