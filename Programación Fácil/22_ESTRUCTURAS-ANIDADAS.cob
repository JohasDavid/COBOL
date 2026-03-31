       IDENTIFICATION DIVISION.
       PROGRAM-ID. CAPITULO22.
       DATA DIVISION.
       FILE SECTION.
       WORKING-STORAGE SECTION.

       01 VARIABLE-COMPUESTA.
           05 TEXTO1 PIC X(11) VALUE "Este texto ".
           05 TEXTO2 PIC X(36) VALUE 
           "Pertenece a la estructura principal".
           05 SUB-VARIABLE-COMPUESTA.
               10 TEXTO3 PIC X(11) VALUE "Este texto ".
               10 TEXTO4 PIC X(37) VALUE  
               "Pertenece a la estructura secundaria".

       PROCEDURE DIVISION.

       MAIN-PROCEDURE.
           DISPLAY VARIABLE-COMPUESTA.
           DISPLAY SUB-VARIABLE-COMPUESTA.
               STOP RUN.
       END PROGRAM CAPITULO22.     
