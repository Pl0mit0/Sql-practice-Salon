--13. Modificar la precisi�n de al menos un campo num�rico usando ALTER TABLE.

ALTER TABLE servicios 
MODIFY precio NUMBER(7,2);

--14. Modificar el tipo de dato de al menos un campo usando ALTER TABLE MODIFY.

ALTER TABLE servicios 
MODIFY duracion_minutos VARCHAR(30);