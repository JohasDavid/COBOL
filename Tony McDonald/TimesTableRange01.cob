       >>SOURCE FORMAT FREE
IDENTIFICATION DIVISION.
PROGRAM-ID. TimesTableRange01.
AUTHOR. Johas David Morales.
ENVIRONMENT DIVISION.
DATA DIVISION.
WORKING-STORAGE SECTION.

01 A-TABLE PIC 99.
01 START-OF-RANGE PIC 99.
01 END-OF-RANGE PIC 99.
01 THE-RESULT PIC ZZ9.
01 A-TABLED PIC ZZ9.
01 START-OF-RANGED PIC Z9.
01 END-OF-RANGED PIC Z9.
01 YES-NO PIC X.

PROCEDURE DIVISION.

PROGRAM-BEGIN.

       PERFORM GET-USER-INPUT.
       PERFORM DISPLAY-TABLE.
       PERFORM GO-AGAIN.

PROGRAM-DONE.
       STOP RUN.

GET-USER-INPUT.
       DISPLAY "Please use integers only.".
       DISPLAY "Enter multiplication table between 1 and 12.".
       ACCEPT A-TABLE.
       MOVE A-TABLE TO A-TABLED.
       PERFORM CHECK-INPUT-1.
       DISPLAY "Enter start of range.".
       ACCEPT START-OF-RANGE.
       MOVE START-OF-RANGE TO START-OF-RANGED.
       PERFORM CHECK-INPUT-2
       DISPLAY "Enter end of range.".
       ACCEPT END-OF-RANGE.
       MOVE END-OF-RANGE TO END-OF-RANGED.
       PERFORM CHECK-INPUT-3.

CHECK-INPUT-1.
       IF A-TABLE < 1 OR A-TABLE > 12 
           DISPLAY "Error! Please enter a legal integer."
           DISPLAY "Enter a times table between 1 and 12."
           ACCEPT A-TABLE
           MOVE A-TABLE TO A-TABLED
           PERFORM CHECK-INPUT-1.
CHECK-INPUT-2.
       IF START-OF-RANGE < 1 OR START-OF-RANGE > 11
           DISPLAY "Error! Please enter a legal integer."
           DISPLAY "Enter a start range table between 1 and 12."
           ACCEPT START-OF-RANGE
           MOVE START-OF-RANGE TO START-OF-RANGED
           PERFORM CHECK-INPUT-2.

CHECK-INPUT-3.
       IF END-OF-RANGE < START-OF-RANGE + 1 OR END-OF-RANGE > 12
           DISPLAY "Error! Please anter a legal integer greater than " 
           START-OF-RANGED " and 12 or less."
           ACCEPT END-OF-RANGE
           MOVE END-OF-RANGE TO END-OF-RANGED
           PERFORM CHECK-INPUT-3.
              
DISPLAY-TABLE.           
           DISPLAY "The table of " A-TABLED " between " START-OF-RANGED 
           " and " END-OF-RANGED.
           PERFORM CALCULATE-TABLE
           VARYING START-OF-RANGE FROM START-OF-RANGE BY 1
           UNTIL START-OF-RANGE > END-OF-RANGE.
CALCULATE-TABLE.
       COMPUTE THE-RESULT = START-OF-RANGE * A-TABLE.
       MOVE START-OF-RANGE TO START-OF-RANGED.
       DISPLAY START-OF-RANGED " * " A-TABLED " = " THE-RESULT.
GO-AGAIN.
       DISPLAY "Do you want to go again (Y/N)?".
       ACCEPT YES-NO.
       IF YES-NO = "Y" OR YES-NO = "y"
           PERFORM PROGRAM-BEGIN

       ELSE IF YES-NO = "N" OR "n"
           PERFORM PROGRAM-DONE

       ELSE 
           PERFORM GO-AGAIN.
