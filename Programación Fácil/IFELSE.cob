       >>SOURCE FORMAT FREE

IDENTIFICATION DIVISION.
PROGRAM-ID. IFELSE.
DATA DIVISION.

WORKING-STORAGE SECTION.
01 NUM1 PIC 9(4).
01 NUM2 PIC 9(4).
01 RESULTADO PIC 9(5).

PROCEDURE DIVISION.

PROGRAM-BEGIN.
       DISPLAY "Introduce el primer número.".
       ACCEPT NUM1.
       DISPLAY "Introduce el segundo número.".
       ACCEPT NUM2.

       PERFORM SUMA.
       PERFORM CONDICIONAL.

PROGRAM-DONE.
       STOP RUN.

SUMA.
       ADD NUM1 TO NUM2 GIVING RESULTADO.

CONDICIONAL.
       IF RESULTADO > 50
           DISPLAY "El resultado es mayor que 50"
       ELSE DISPLAY "El resultado es menor o igual que 50".
           