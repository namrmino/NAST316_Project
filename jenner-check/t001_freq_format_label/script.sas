/* Adapted from survey.sas (namrmino/NAST316_Project) — PROC FORMAT + LABEL +
   PROC PRINT + demographic PROC FREQ section, unmodified in logic.
   Original reads the survey CSV via PROC IMPORT with a hardcoded Windows path;
   here the same 51-column survey data is supplied inline via autoexec.sas so
   the bundle is self-contained. Variable names, formats, and labels are
   copied verbatim from the author's script. */

proc format;
   value F1W 1='남자' 2='여자';
   value F2W 1='20~21' 2='22~23' 3='24~26' 4='27 ~ 29' 5='30 이상';
   value F3W 1='1학년' 2='2학년' 3='3학년' 4='4학년';
   value F4W 1='기숙사' 2='자취/하숙' 3='통학';
   value F5W 1='있다' 2='없다';
   value F6W 1='서울/인천' 2='경기도' 3='강원도' 4='충청도/대전/세종' 5='경상도/부산/대구' 6='전라도/광주' 7='제주도';
run;

/* 포맷 변수들을 데이터로 적용 + 변수 이름의 출력값을 변경(label) */
DATA SURVEY;
   SET SURVEY;
LABEL
   F1="성별" F2="나이" F3="학년" F4="주거" F5="이성친구" F6="지역"
;
RUN;

/* 수정 데이터를 출력 (LABEL 옵션) */
PROC PRINT DATA = SURVEY LABEL;
RUN;

/*빈도분석*/
proc freq data=survey;
   tables F1 F2 F3 F4 F5 F6;
run;
