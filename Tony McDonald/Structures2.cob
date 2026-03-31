               >> SOURCE FORMAT FREE
       IDENTIFICATION DIVISION.
       PROGRAM-ID. STRUCTURES.
       AUTHOR. Johas David Morales.
       ENVIRONMENT DIVISION.
       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 FULL-NAME.
           05 THE-NUMBER PIC Z9    VALUE ZEROS.
           05 FILLER PIC X        VALUE SPACE.
           05 FILLER PIC X(8)      VALUE "Name: ".
           05 FIRST-NAME PIC X(10) VALUE SPACES.
           05 LAST-NAME PIC X(15)  VALUE SPACES.

       PROCEDURE DIVISION.

       PROGRAM-BEGIN.
           MOVE 1 TO THE-NUMBER.
           MOVE "Tony" TO FIRST-NAME.
           MOVE "McDonald" TO LAST-NAME.
        
           DISPLAY FULL-NAME.
       PROGRAM-END.
           STOP RUN.
