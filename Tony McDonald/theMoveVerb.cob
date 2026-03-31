       >> SOURCE FORMAT FREE 
       IDENTIFICATION DIVISION.
       PROGRAM-ID. theMoveVerb.
       ENVIRONMENT DIVISION.
       DATA DIVISION.

       WORKING-STORAGE SECTION.

       01 A-GREATING PIC X(20).
       01 A-NAME PIC X(6).
       01 A-NUMBER PIC 99.

       PROCEDURE DIVISION.

       PROGRAM-BEGIN.

       DISPLAY "Enter your name.".

       ACCEPT A-NAME.
      *> A-GREATING IS SET TO HELLO. THIS IS CALLED INITIALISING.
           MOVE "Hello" TO A-GREATING.
      *> A-NUMBER IS INITIALISED TO 1.
           MOVE 1 TO A-NUMBER.

       DISPLAY "Greating " A-NUMBER " is " A-GREATING A-NAME.

      *> A-GREATING is CHANGED TO SHALOM.
           
           MOVE "Shalom" TO A-GREATING.

           MOVE 2 TO A-NUMBER.

           DISPLAY "Greating " A-NUMBER " is " A-GREATING A-NAME.

       PROGRAM-DONE.

       STOP RUN.
