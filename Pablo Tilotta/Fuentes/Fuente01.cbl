       IDENTIFICATION DIVISION.
       PROGRAM-ID. "INICIO".
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       SPECIAL-NAMES.
           DECIMAL-POINT IS COMMA.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.

           SELECT OPTIONAL CLIENTES ASSIGN TO "./clientes.dat"
                   ORGANIZATION INDEXED
                   ACCESS MODE DYNAMIC
                   RECORD KEY IS ID_CLIENTE
                   ALTERNATE KEY CLI_NOMBRE WITH DUPLICATES
                   ALTERNATE KEY CLI_ALT_2 WITH DUPLICATES
                   STATUS ST-FILE.
       DATA DIVISION.
       FILE SECTION.

       FD CLIENTES.

       01 REG-CLIENTES.
           03 ID_CLIENTE.
               05 CLI_ID           PIC 9(7).
           03 CLI_SALDO            PIC S9(7)V9(3).
           03 CLI_NOMBRE           PIC X(70).
           03 CLI_DIRECCION        PIC X(80).
           03 CLI_CODPOST          PIC X(10).
           03 CLI_CATEGORIA        PIC X.
           03 CLI_ALT_2.
               05 CLI_CATEGORIA_2  PIC X.
               05 CLI_NOMBRE_2     PIC X(60).
           03 CLI_RAZONSOCIAL      PIC X(60).
           03 CLI_VENTAS.
               04 CLIVENTAS OCCURS 12 TIMES.
                   05 CLI_TOTAL    PIC S9(9)V99.
           03 FILLER               PIC X(260).

       WORKING-STORAGE SECTION.
       01 ST-FILE          PIC XX.
       01 X                PIC X.
       77 BANDERA          PIC 9.
       01 SALDO-Z          PIC Z(6)9,99.
       
       PROCEDURE DIVISION.

       PABLO.
           PERFORM ABRO-ARCHIVOS.
           PERFORM GRABO-DATOS THRU F-GRABO-DATOS.
           PERFORM CIERRO-ARCHIVOS.
           STOP RUN.
       ABRO-ARCHIVOS.
           OPEN I-O CLIENTES.
           IF ST-FILE > "07"
               DISPLAY "ERROR ABRIENDO EL ARCHIVO".
      * Todo lo que sea mayor a 08 es error.     
       

       CIERRO-ARCHIVOS.
           CLOSE CLIENTES.
       GRABO-DATOS.
      * INITIALIZE para "blanquear" el registro. 
           INITIALIZE REG-CLIENTES.
           MOVE 1 TO CLI_ID.        
           MOVE 0 TO  CLI_SALDO.     
           MOVE "VAR-MOBRE" TO CLI_NOMBRE.           
           MOVE "W-DIRECCION" TO CLI_DIRECCION.  

       GRABO-REGISTRO.
           WRITE REG-CLIENTES.
      *El error 99 es un error de lockeo, pone el go to para que entre 
      * en loop hasta que tenga el archivo disponible.

           IF ST-FILE = "99" GO TO GRABO-DATOS.
           IF ST-FILE > "07"
               DISPLAY "ERROR GRABANDO EL ARCHIVO".
       F-GRABO-DATOS.
           EXIT.
                 
           
       END PROGRAM "INICIO".
      