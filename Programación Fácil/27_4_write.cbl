       IDENTIFICATION DIVISION.
       PROGRAM-ID. 27_4_WRITE.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.

       FILE-CONTROL.
       COPY "./28_ARCHIVO-FISICO.cbl".

       DATA DIVISION.
       FILE SECTION.
       COPY "./28_ARCHIVO-LOGICO.cbl".

       WORKING-STORAGE SECTION.
       01  IDENTIFICADOR PIC X(36)
           VALUE "Introduce un ID del nuevo empleado: ".
       01  NOMBRE PIC X(33)
           VALUE "Introduce un nombre de empleado: ".
       01  APELLIDOS PIC X(27)
           VALUE "Introduce los apellidos: ".
       01  EDAD PIC X(19)
           VALUE "Introduce la edad: ".
       01  TELEFONO PIC X(33)
           VALUE "Introduce un numero de telefono: ".
       01  DIRECCION PIC X(30)
           VALUE "Introduce una direccion: ".
       
       01  SI-NO PIC X.
       01 ENTRADA PIC X.

       PROCEDURE DIVISION.
       MAIN-LOGIC SECTION.
       PROGRAM-BEGIN.
      * SI-NO y ENTRDA son variables que hacen que el PERFORM sea while
       PERFORM PROCEDIMIENTO-DE-APERTURA.
       MOVE "S" TO SI-NO.
       PERFORM AGREGAR-REGISTROS
       UNTIL SI-NO ="N".
       PERFORM PROCEDIMIENTO-DE-CIERRE.

       FINALIZA-PROGRAMA.
           STOP RUN.

       PROCEDIMIENTO-DE-APERTURA. 
       OPEN I-O EMPLEADOS-ARCHIVO.

       PROCEDIMIENTO-DE-CIERRE.
       CLOSE EMPLEADOS-ARCHIVO.

       AGREGAR-REGISTROS.
       MOVE "N" TO ENTRADA.
       PERFORM OBTENER-CAMPOS
       UNTIL ENTRADA = "S".
       PERFORM ESCRIBIR-REGISTRO.
       PERFORM REINICIAR.

       OBTENER-CAMPOS.
       MOVE SPACE TO EMPLEADOS-REGISTRO.
       DISPLAY IDENTIFICADOR.
       ACCEPT EMPLEADOS-ID.
       DISPLAY NOMBRE.
       ACCEPT EMPLEADOS-NOMBRE.
       DISPLAY APELLIDOS.
       ACCEPT EMPLEADOS-APELLIDOS.
       DISPLAY EDAD.
       ACCEPT EMPLEADOS-EDAD.
       DISPLAY TELEFONO.
       ACCEPT EMPLEADOS-TELEFONO.
       DISPLAY DIRECCION.
       ACCEPT EMPLEADOS-DIRECCION.
       PERFORM CONTINUAR.

       CONTINUAR.
       MOVE "S" TO ENTRADA.
       IF EMPLEADOS-NOMBRE = SPACE 
       MOVE "N" TO ENTRADA.

       ESCRIBIR-REGISTRO.
       WRITE EMPLEADOS-REGISTRO.

       REINICIAR. 
       DISPLAY "¿Quieres almacenar otro registro en la base de datos?".
       ACCEPT SI-NO.
       IF SI-NO = "s"
       MOVE "S" TO SI-NO.
       IF SI-NO NOT = "S"
       MOVE "N" TO SI-NO.

       END PROGRAM 27_4_WRITE.

     

