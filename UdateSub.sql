--9. Realizar un UPDATE usando una subconsulta como valor a asignar.

UPDATE empleados 
    SET PRIMER_NOMBRE = (SELECT PRIMER_NOMBRE
                            FROM clientes
                            WHERE id_cliente = 1);
    WHERE id_empleado = 1;
