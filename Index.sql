--4. Crear al menos un indice en columnas de b�squeda frecuente del negocio.

CREATE INDEX idx_citas
    ON citas (fecha_cita, estado_cita, observacion, total);
    
SELECT * FROM user_indexes
WHERE index_name = 'idx_citas';