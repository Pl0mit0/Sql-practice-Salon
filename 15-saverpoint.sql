--15. Usar SAVEPOINT, ROLLBACK y COMMIT � demostrar al menos un escenario de cada uno.

BEGIN   
    UPDATE clientes 
        SET telefono = '8096451234'
    WHERE id_cliente = 2;
    
    SAVEPOINT A;
      
    UPDATE clientes 
        SET telefono = '8095678989'
    WHERE id_cliente = 2;
    
    ROLLBACK TO A;
    COMMIT;
    END;
    /
SELECT * 
FROM clientes
WHERE id_cliente = 2;
COMMIT;
