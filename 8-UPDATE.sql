--8. Actualizar registros con UPDATE � al menos 3 actualizaciones distintas.

UPDATE clientes
    SET PRIMER_NOMBRE = 'Luffy',
    APELLIDO ='Monkey D.'
    WHERE id_cliente = 6;
    
UPDATE clientes
    SET TELEFONO = '8099091000'
    WHERE id_cliente = 2; 
    
UPDATE clientes
    SET PRIMER_NOMBRE = 'Roger',
    APELLIDO ='Gol D.'
    WHERE id_cliente = 5;
    
UPDATE servicios
    SET duracion_minutos = 'Aprox 30m'
    WHERE id_servicio = 2;

UPDATE citas
    SET OBSERVACION = 'Simple lavado con peinado'
    WHERE id_cita = 2;
