               >> SOURCE FORMAT FREE
       IDENTIFICATION DIVISION.
       PROGRAM-ID. STRUCTURES.
       AUTHOR. Johas David Morales.
       ENVIRONMENT DIVISION.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       *> El 77 es para declarar variables que no son estructuras
       77 VAR-1 PIC X(10) VALUE 'Tiger'.
       77 VAR-2 PIC X(10) VALUE 'Olive'.

       01 TABLE-OF-NAMES.
           05 COLUMN-HEADER OCCURS 25 TIMES.
               10 FIRST-NAME PIC X(10) VALUE 'Tony'.
               10 LAST-NAME PIC X(15)  VALUE 'McDonald'.

       PROCEDURE DIVISION.

       PROGRAM-BEGIN.
   
  
           DISPLAY TABLE-OF-NAMES.

           DISPLAY TABLE-OF-NAMES.
           DISPLAY VAR-1.
           DISPLAY VAR-2.

       PROGRAM-END.
           STOP RUN.
