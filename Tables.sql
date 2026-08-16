2. Crear 4 tablas relacionadas al negocio asignado, incluyendo:
    � Primary Key en cada tabla
    � Foreign Keys que relacionen las tablas entre s�
    � Constraints: NOT NULL, CHECK con l�gica real del negocio y UNIQUE donde aplique
*/

CREATE TABLE clientes (
    id_cliente NUMBER(6) NOT NULL,
    primer_nombre VARCHAR2(20),
    apellido VARCHAR2(25) NOT NULL ,
    telefono VARCHAR2(15),
    correo VARCHAR2(30) UNIQUE NOT NULL,
    fecha_inicio DATE,
    CONSTRAINT pk_clientes PRIMARY KEY (id_cliente)
    );

CREATE TABLE empleados(
    id_empleado NUMBER(6) NOT NULL,
    primer_nombre VARCHAR2(20),
    apellido VARCHAR2(20) NOT NULL,
    cargo VARCHAR2(20),
    telefono VARCHAR2(20) NOT NULL,
    salario NUMBER(10) NOT NULL,
    fecha_ingreso DATE,
    CONSTRAINT pk_empleado PRIMARY KEY (id_empleado),
    CONSTRAINT ck_salario CHECK (salario > 0)
);

CREATE TABLE servicios (
    id_servicio NUMBER(6) NOT NULL,
    nombre_servicio VARCHAR2 (30) UNIQUE NOT NULL,
    descripcion VARCHAR2 (100),
    precio NUMBER(8,2),
    duracion_minutos NUMBER(5),
    estado VARCHAR2(20) NOT NULL,
    CONSTRAINT pk_servicio PRIMARY KEY (id_servicio),
    CONSTRAINT ck_precio CHECK (precio > 0),
    CONSTRAINT ck_duracion_minutos CHECK (duracion_minutos > 0),
    CONSTRAINT ck_estado_servicio CHECK (estado IN ('ACTIVO','INACTIVO'))
);

CREATE TABLE citas (
    id_cita NUMBER(6) NOT NULL,
    id_cliente NUMBER(6),
    id_empleado NUMBER(6),
    id_servicio NUMBER(6),
    fecha_cita DATE,
    estado_cita VARCHAR2(35),
    observacion VARCHAR2(150),
    total NUMBER(10),
    CONSTRAINT pk_cita PRIMARY KEY (id_cita),
    CONSTRAINT fk_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    CONSTRAINT fk_empleado FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado),
    CONSTRAINT fk_servicio FOREIGN KEY (id_servicio) REFERENCES servicios(id_servicio),
    CONSTRAINT ck_estado_cita CHECK (estado_cita IN('PENDIENTE','COMPLETADA','CANCELADA')),
    CONSTRAINT ck_total CHECK (total >= 0)   
);