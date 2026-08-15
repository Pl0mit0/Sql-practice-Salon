--1. Crear un usuario, esquema y otorgarle los privilegios necesarios para trabajar.

CREATE USER esmeralda IDENTIFIED BY kikla;

ALTER USER esmeralda QUOTA UNLIMITED ON USERS;
GRANT CONNECT, RESOURCE TO esmeralda;
GRANT CREATE SESSION TO esmeralda;
GRANT CREATE TABLE TO esmeralda;
GRANT CREATE VIEW TO esmeralda;
GRANT CREATE SEQUENCE TO esmeralda;
GRANT CREATE SYNONYM TO esmeralda;

GRANT ALL PRIVILEGES TO esmeralda;