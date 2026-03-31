               >> SOURCE FORMAT FREE
       IDENTIFICATION DIVISION.
       PROGRAM-ID. STRUCTURES.
       AUTHOR. Johas David Morales.
       ENVIRONMENT DIVISION.
       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 TABLE-OF-NAMES.
           05 THE-NUMBER PIC 99    VALUE ZEROS.
           05 FILLER PIC X        VALUE SPACE.
           05 COLUMN-HEADER.
               10 FIRST-NAME PIC X(10) VALUE SPACES.
               10 LAST-NAME PIC X(15)  VALUE SPACES.

       PROCEDURE DIVISION.

       PROGRAM-BEGIN.
           MOVE 1 TO THE-NUMBER.
           MOVE "Tony" TO FIRST-NAME.
           MOVE "McDonald" TO LAST-NAME.
           DISPLAY TABLE-OF-NAMES.

           ADD 1 TO THE-NUMBER.

           MOVE "Johas" TO FIRST-NAME.
           MOVE "Morales" TO LAST-NAME.
           DISPLAY TABLE-OF-NAMES.


       PROGRAM-END.
           STOP RUN.
