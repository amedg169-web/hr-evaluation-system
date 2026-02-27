# HR Evaluation System (Oracle PL/SQL)

## Overview
This project is a simple HR performance evaluation system built using Oracle Database and PL/SQL.

It automatically:
- Calculates total evaluation score
- Generates final rating
- Controls status workflow (Draft → Submitted → Approved/Rejected)

---

## Rating Logic

Total Score → Final Rating

90+  → EXCELLENT  
80–89 → VERY GOOD  
70–79 → GOOD  
60–69 → FAIR  
Below 60 → POOR  

---

## Project Files

01_TABLES.sql  
02_SEQUENCES.sql  
03_TRIGGERS.sql  
04_PACKAGE_SPEC.sql  
05_PACKAGE_BODY.sql  
06_SAMPLE_DATA.sql  

---

## How to Run

1. Run tables file  
2. Run sequences file  
3. Run package spec  
4. Run package body  
5. Run triggers  
6. Run sample data  

Then test:

SELECT * FROM PX_EVAL_HEADER;

BEGIN
  PX_EVAL_PKG.CHANGE_STATUS(1,'SUBMITTED');
END;
/