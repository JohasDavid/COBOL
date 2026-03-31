       IDENTIFICATION DIVISION.
       PROGRAM-ID. 21_FILLER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.

       01 VARIABLE-COMPUESTA.
           05 TEXTO-1 PIC X(15) VALUE "Texto 1 -".
           05 FILLER  PIC X(15) VALUE "TEXTO FILLER".
           05 TEXTO-2 PIC X(15) VALUE "Texto 2 - ".

       PROCEDURE DIVISION.

       PROGRAM-BEGIN.
           DISPLAY VARIABLE-COMPUESTA.
           MOVE "Nuevo valor - " TO TEXTO-1.
           MOVE "Nuevo valor - " TO TEXTO-2.
           DISPLAY VARIABLE-COMPUESTA.
           STOP RUN.

       END PROGRAM 21_FILLER. 
       