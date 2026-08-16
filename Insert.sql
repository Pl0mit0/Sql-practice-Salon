
--6. Insertar al menos 5 registros en cada tabla usando los sequences creados.

--Insert tabla clientes
INSERT INTO clientes (ID_CLIENTE, PRIMER_NOMBRE, APELLIDO, TELEFONO, CORREO, FECHA_INICIO)
    VALUES (sq_clientes.NEXTVAL, 'Pedro', 'Marte Vargue', '8098887777', 'yuyu@gmail.com', SYSDATE);

INSERT INTO clientes (ID_CLIENTE, PRIMER_NOMBRE, APELLIDO, TELEFONO, CORREO, FECHA_INICIO)
    VALUES (sq_clientes.NEXTVAL, 'Gian', 'Ramirez', '8093335555', 'GianRamirez@gmail.com', SYSDATE);

INSERT INTO clientes (ID_CLIENTE, PRIMER_NOMBRE, APELLIDO, TELEFONO, CORREO, FECHA_INICIO)
    VALUES (sq_clientes.NEXTVAL, 'Gol', 'D. Roger', '8093335555', 'D.Roger@gmail.com', SYSDATE);
    
INSERT INTO clientes (ID_CLIENTE, PRIMER_NOMBRE, APELLIDO, TELEFONO, CORREO, FECHA_INICIO)
    VALUES (sq_clientes.NEXTVAL, 'Monkey', 'D. Luffy', '8092225555', 'D.Luffy@gmail.com', SYSDATE); 
    
INSERT INTO clientes (ID_CLIENTE, PRIMER_NOMBRE, APELLIDO, TELEFONO, CORREO, FECHA_INICIO)
    VALUES (sq_clientes.NEXTVAL, 'Asuka', 'Langley', '8099094545', 'LangleySoryu@gmail.com', SYSDATE);
SELECT * FROM clientes;


--insert en servicios
INSERT INTO servicios (ID_SERVICIO, NOMBRE_SERVICIO, DESCRIPCION, PRECIO, DURACION_MINUTOS, ESTADO)
    VALUES (sq_servicios.NEXTVAL, 'Corte de cabello', 'Realizamos un corte y peinado a su preferencia con tijeras', 1500, 'Aprox 30m', 'ACTIVO');

INSERT INTO servicios (ID_SERVICIO, NOMBRE_SERVICIO, DESCRIPCION, PRECIO, DURACION_MINUTOS, ESTADO)
    VALUES (sq_servicios.NEXTVAL, 'Manicure', 'Limpieza, cuidado y preparacion de sus u�as, incluye u�as largas', 2500, 'Aprox 1h', 'ACTIVO');

INSERT INTO servicios (ID_SERVICIO, NOMBRE_SERVICIO, DESCRIPCION, PRECIO, DURACION_MINUTOS, ESTADO)
    VALUES (sq_servicios.NEXTVAL, 'Pedicure', 'Limpieza, cuidado y preparacion de sus pies y su piel', 2000, 'Aprox 1h', 'ACTIVO');

INSERT INTO servicios (ID_SERVICIO, NOMBRE_SERVICIO, DESCRIPCION, PRECIO, DURACION_MINUTOS, ESTADO)
    VALUES (sq_servicios.NEXTVAL, 'Tratamiento capilar', 'procedimiento para mejorar la salud, nutrici�n y apariencia del cabello', 2000, 'Aprox 2h', 'ACTIVO');

SELECT * FROM servicios;

--INSERT empleados
INSERT INTO empleados (ID_EMPLEADO, PRIMER_NOMBRE, APELLIDO, CARGO, TELEFONO, SALARIO, FECHA_INGRESO)
    VALUES (sq_empleados.NEXTVAL, 'Ochaco', 'Uraraka', 'Recepcionista', 8095667777, 30000, SYSDATE);
    
INSERT INTO empleados (ID_EMPLEADO, PRIMER_NOMBRE, APELLIDO, CARGO, TELEFONO, SALARIO, FECHA_INGRESO)
    VALUES (sq_empleados.NEXTVAL, 'Momo', 'Yaoyorozu', 'Peluquera', 8292345555, 55000, SYSDATE);

INSERT INTO empleados (ID_EMPLEADO, PRIMER_NOMBRE, APELLIDO, CARGO, TELEFONO, SALARIO, FECHA_INGRESO)
    VALUES (sq_empleados.NEXTVAL, 'Mina', 'Ashido', 'Estilista', 8298882222, 50000, SYSDATE);

INSERT INTO empleados (ID_EMPLEADO, PRIMER_NOMBRE, APELLIDO, CARGO, TELEFONO, SALARIO, FECHA_INGRESO)
    VALUES (sq_empleados.NEXTVAL, 'Kyoka', 'Jiro', 'Peluquero', 8293427890, 55000, SYSDATE);

INSERT INTO empleados (ID_EMPLEADO, PRIMER_NOMBRE, APELLIDO, CARGO, TELEFONO, SALARIO, FECHA_INGRESO)
    VALUES (sq_empleados.NEXTVAL, 'Izuku', 'Midoriya', 'Manicurista', 8093427810, 45000, SYSDATE);

SELECT * FROM empleados;

--INSERT CITAS
INSERT INTO citas (ID_CITA, ID_CLIENTE, ID_EMPLEADO, ID_SERVICIO, FECHA_CITA, ESTADO_CITA, OBSERVACION, TOTAL)
VALUES (sq_citas.NEXTVAL, 1, 21, 21, '21-APR-26', 'PENDIENTE', 'Corte lijero con tijeras quiere que le bajen un poco de los lados y le den forma', 1500);

INSERT INTO citas (ID_CITA, ID_CLIENTE, ID_EMPLEADO, ID_SERVICIO, FECHA_CITA, ESTADO_CITA, OBSERVACION, TOTAL)
VALUES (sq_citas.NEXTVAL, 1, 2, 2, '19-APR-26', 'PENDIENTE', 'Simple lavado con peinado', 1200);

INSERT INTO citas (ID_CITA, ID_CLIENTE, ID_EMPLEADO, ID_SERVICIO, FECHA_CITA, ESTADO_CITA, OBSERVACION, TOTAL)
VALUES (sq_citas.NEXTVAL, 2, 2, 2, '19-APR-26', 'PENDIENTE', 'Simple lavado con peinado', 1200);

INSERT INTO citas (ID_CITA, ID_CLIENTE, ID_EMPLEADO, ID_SERVICIO, FECHA_CITA, ESTADO_CITA, OBSERVACION, TOTAL)
VALUES (sq_citas.NEXTVAL, 3, 23, 21, '18-APR-26', 'COMPLETADA', 'Limpieza de su u�as y manos', 2000);

INSERT INTO citas (ID_CITA, ID_CLIENTE, ID_EMPLEADO, ID_SERVICIO, FECHA_CITA, ESTADO_CITA, OBSERVACION, TOTAL)
VALUES (sq_citas.NEXTVAL, 6, 23, 24, '18-APR-26', 'CANCELADA', 'Tratamiento para un cabello mas hidratado, pelo rizado', 2000);

SELECT * FROM citas;