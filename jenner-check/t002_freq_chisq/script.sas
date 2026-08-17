/* Adapted from survey.sas (namrmino/NAST316_Project) — the chi-square /
   Cramer's V crosstab section. Logic copied verbatim: demographic
   variables (F1-F6) crossed against a subset of attitude/behavior
   variables (A/B/C/D/E), with CHISQ NOROW NOCOL exactly as the author
   specified. Comment preserved from the source (Korean: "chi^2 test +
   Cramer's V"). */

/*chi^2 검정 (chi^2) + 크래머 V (cramer's V)*/
proc freq data=survey;
   tables (F1 F2 F3 F4 F5 F6) * (A1 A2 A4 B1 B3 B4 B6 B7  C1_1 C1_4 C2_3 C4_2 C4_3 C5_2 C6_1 D1 D6 E1 E2 E3 E4)/chisq norow nocol;
run;
