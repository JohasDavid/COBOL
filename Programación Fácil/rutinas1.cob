       >>SOURCE FORMAT FREE
       IDENTIFICATION DIVISION.
       PROGRAM-ID. rutinas1.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       PROCEDURE DIVISION.

       PROGRAM-BEGIN.

       RUTINA01.
           DISPLAY "Esta es la rutina 01.".
           PERFORM RUTINA03.

       RUTINA02.
           DISPLAY "Esta es la rutina 02.".
           GO TO RUTINA04.

       RUTINA03.
           DISPLAY "Esta es la rutina 03.".
           PERFORM RUTINA02.

       RUTINA04.
           DISPLAY "Esta es la rutina 04.".
           DISPLAY "Finaliza el programa.".
       PROGRAM-DONE.
           STOP RUN.
        
     