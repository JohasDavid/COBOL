       IDENTIFICATION DIVISION.
       PROGRAM-ID. 27_5_READ.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.

       FILE-CONTROL.
       COPY "./28_ARCHIVO-FISICO.cbl".

       DATA DIVISION.
       FILE SECTION.
       COPY "./28_ARCHIVO-LOGICO.cbl".

       WORKING-STORAGE SECTION.
       77  LEE-TODO PIC X.

       PROCEDURE DIVISION.
       EMPIEZA-PROGRAMA.
       PERFORM PROCEDIMIENTO-DE-APERTURA.
       MOVE "0" TO LEE-TODO.
       PERFORM LEE-SIGUIENTE-REGISTRO.
           IF LEE-TODO = "1"
           DISPLAY "No se encontraron registros en el archivo."
           ELSE 
               PERFORM MUESTRA-CAMPOS
               UNTIL LEE-TODO = "1".
       PERFORM PROCEDIMIENTO-DE-CIERRE.

       FINALIZA-PROGRAMA.
           STOP RUN.

       PROCEDIMIENTO-DE-APERTURA.
       OPEN I-O EMPLEADOS-ARCHIVO.

       PROCEDIMIENTO-DE-CIERRE.
       CLOSE EMPLEADOS-ARCHIVO.

       MUESTRA-CAMPOS.
       DISPLAY "ID: "              EMPLEADOS-ID
               " Nombre: "          EMPLEADOS-NOMBRE
               " Apellidos: "       EMPLEADOS-APELLIDOS
               " Edad: "            EMPLEADOS-EDAD
               " Direccion: "       EMPLEADOS-DIRECCION
               " Telefono: "        EMPLEADOS-TELEFONO.

       PERFORM LEE-SIGUIENTE-REGISTRO.
       
       LEE-SIGUIENTE-REGISTRO.
       READ EMPLEADOS-ARCHIVO NEXT RECORD 
       AT END MOVE "1" TO LEE-TODO.

       END PROGRAM 27_5_READ.
               
      

