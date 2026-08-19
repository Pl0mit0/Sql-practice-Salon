--5. Deshabilitar y volver a habilitar al menos un constraint con DISABLE/ENABLE CONSTRAINT.

ALTER TABLE citas
    DISABLE CONSTRAINT ck_total;

ALTER TABLE citas
    ENABLE CONSTRAINT ck_total;