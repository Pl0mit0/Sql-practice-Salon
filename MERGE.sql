--12. Usar MERGE � insertar si el registro no existe, actualizar si ya existe.

SELECT * FROM clientes;
MERGE INTO clientes c
 USING ( SELECT 1 AS id_cliente,
               'Pedro' AS primer_nombre,
               'Marte Vargas' AS apellido,
               '8098887777' AS telefono,
               'yuyu@gmail.com' AS correo,
               '16-APR-26' AS fecha_inicio
        FROM dual
        )d
    ON (c.id_cliente = d.id_cliente)
    WHEN MATCHED THEN
        UPDATE 
            SET c.primer_nombre = d.primer_nombre,
                c.apellido = d.apellido,
                c.telefono = d.telefono,
                c.correo = d.correo,
                c.fecha_inicio = d.fecha_inicio
    WHEN NOT MATCHED THEN
        INSERT (id_cliente, primer_nombre, apellido, telefono, correo, fecha_inicio)
        VALUES (d.id_cliente, d.primer_nombre, d.apellido, d.telefono, d.correo, d.fecha_inicio
    );