       >>SOURCE FORMAT FREE 
       IDENTIFICATION DIVISION.
       PROGRAM-ID. IF_Free02.
       AUTHOR. Johas Morales.
       ENVIRONMENT DIVISION.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NUM              PIC 9.
       01 USER-LET-ONE     PIC X.
       01 USER-LET-TWO     PIC X.

       PROCEDURE DIVISION.

       PROGRAM-BEGIN.
           PERFORM INITIALIZE-PROGRAM.
           PERFORM GET-INPUT.
           PERFORM MAKE-DECISION.

       PROGRAM-DONE.
           STOP RUN.

       INITIALIZE-PROGRAM.
           MOVE " " TO USER-LET-ONE.
           MOVE " " TO USER-LET-TWO.
           MOVE 1 TO NUM.

       MAKE-DECISION.
           IF USER-LET-ONE < USER-LET-TWO
           DISPLAY "Answer is: "
           DISPLAY " "
           DISPLAY USER-LET-ONE " Comes before " USER-LET-TWO
           DISPLAY " ".

           IF USER-LET-TWO < USER-LET-ONE
           DISPLAY "Answer is: "
           DISPLAY " "
           DISPLAY USER-LET-TWO " Comes before " USER-LET-ONE
           DISPLAY " ".

       GET-INPUT.
           DISPLAY "Please enter letter " NUM " (No more than 1 char.)".
           DISPLAY USER-LET-ONE.
           ACCEPT USER-LET-ONE.
           DISPLAY " ".
           ADD 1 TO NUM.
           DISPLAY "Please enter letter " NUM " (No more than 1 char.)".
           ACCEPT USER-LET-TWO.
           DISPLAY " ".
