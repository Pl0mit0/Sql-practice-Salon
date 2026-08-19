--11. Usar INSERT ALL para insertar en al menos dos tablas en una sola instrucci�n.

INSERT ALL
    INTO empleados
    (ID_EMPLEADO, PRIMER_NOMBRE, APELLIDO, CARGO, TELEFONO, SALARIO, FECHA_INGRESO) 
    VALUES (sq_empleados.NEXTVAL, 'Rodrigo', 'Morales', 'manicurista', 8091234567, 45000, SYSDATE)
    INTO servicios
    (ID_SERVICIO, NOMBRE_SERVICIO, DESCRIPCION, PRECIO, DURACION_MINUTOS, ESTADO)
    VALUES (sq_servicios.NEXTVAL, 'Labado de pelo', 'Labado y secado del pelo con un tratamiendo para su hidratacion', 1200, 'APROX 30 minutos','ACTIVO')
SELECT *FROM dual;