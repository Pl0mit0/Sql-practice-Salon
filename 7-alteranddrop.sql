--7. Agregar al menos una columna nueva a una tabla y renombrar al menos una columna existente.

ALTER TABLE empleados 
ADD sexo VARCHAR2(1);

ALTER TABLE servicios 
RENAME COLUMN estado_cita TO estado_de_cita;

ALTER TABLE servicios
DROP CONSTRAINT ck_duracion_minutos;
