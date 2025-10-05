-- AFP 
INSERT INTO AFP (id_afp, nom_afp) VALUES (210, 'AFP Habitat');
INSERT INTO AFP (id_afp, nom_afp) VALUES (216, 'AFP Cuprum');
INSERT INTO AFP (id_afp, nom_afp) VALUES (222, 'AFP Provida');
INSERT INTO AFP (id_afp, nom_afp) VALUES (228, 'AFP PlanVital');

-- MEDIO_PAGO
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (11, 'Efectivo');
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (12, 'Tarjeta Débito');
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (13, 'Tarjeta Crédito');
INSERT INTO MEDIO_PAGO (id_mpago, nombre_mpago) VALUES (14, 'Cheque');

-- SALUD usando SEQ_SALUD (2050, 2060, 2070, 2080)
INSERT INTO SALUD (id_salud, nom_salud) VALUES (SEQ_SALUD.NEXTVAL, 'Fonasa');
INSERT INTO SALUD (id_salud, nom_salud) VALUES (SEQ_SALUD.NEXTVAL, 'Isapre Colmena');
INSERT INTO SALUD (id_salud, nom_salud) VALUES (SEQ_SALUD.NEXTVAL, 'Isapre Banmédica');
INSERT INTO SALUD (id_salud, nom_salud) VALUES (SEQ_SALUD.NEXTVAL, 'Isapre Cruz Blanca');

COMMIT;

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nombre_empleado, apellido_paterno, apellido_materno,
                      fecha_contratacion, sueldo_base, bono_jefatura, activo, tipo_empleado,
                      cod_empleado, cod_salud, cod_afp)
VALUES (
  SEQ_EMPLEADO.NEXTVAL, '11111111-1', 'Marcela', 'González', 'Pérez',
  DATE '2022-03-15', 950000, 80000, 'S', 'Administrativo',
  NULL,
  (SELECT id_salud FROM SALUD WHERE nom_salud='Fonasa'),
  (SELECT id_afp   FROM AFP   WHERE nom_afp='AFP Habitat')
);

INSERT INTO EMPLEADO
VALUES (
  SEQ_EMPLEADO.NEXTVAL, '22222222-2', 'José', 'Muñoz', 'Ramírez',
  DATE '2021-07-10', 900000, 75000, 'S', 'Administrativo',
  NULL,
  (SELECT id_salud FROM SALUD WHERE nom_salud='Isapre Colmena'),
  (SELECT id_afp   FROM AFP   WHERE nom_afp='AFP Cuprum')
);

INSERT INTO EMPLEADO
VALUES (
  SEQ_EMPLEADO.NEXTVAL, '33333333-3', 'Verónica', 'Soto', 'Alarcón',
  DATE '2020-01-05', 880000, 70000, 'S', 'Vendedor',
  (SELECT id_empleado FROM EMPLEADO WHERE rut_empleado='11111111-1'),
  (SELECT id_salud FROM SALUD WHERE nom_salud='Isapre Colmena'),
  (SELECT id_afp   FROM AFP   WHERE nom_afp='AFP PlanVital')
);

INSERT INTO EMPLEADO
VALUES (
  SEQ_EMPLEADO.NEXTVAL, '44444444-4', 'Luis', 'Reyes', 'Fuentes',
  DATE '2023-04-01', 560000, NULL, 'S', 'Vendedor',
  (SELECT id_empleado FROM EMPLEADO WHERE rut_empleado='11111111-1'),
  (SELECT id_salud FROM SALUD WHERE nom_salud='Isapre Banmédica'),
  (SELECT id_afp   FROM AFP   WHERE nom_afp='AFP PlanVital')
);

INSERT INTO EMPLEADO
VALUES (
  SEQ_EMPLEADO.NEXTVAL, '55555555-5', 'Claudia', 'Fernández', 'Lagos',
  DATE '2023-04-15', 600000, NULL, 'S', 'Vendedor',
  (SELECT id_empleado FROM EMPLEADO WHERE rut_empleado='22222222-2'),
  (SELECT id_salud FROM SALUD WHERE nom_salud='Isapre Banmédica'),
  (SELECT id_afp   FROM AFP   WHERE nom_afp='AFP Cuprum')
);

INSERT INTO EMPLEADO
VALUES (
  SEQ_EMPLEADO.NEXTVAL, '66666666-6', 'Carlos', 'Navarro', 'Vega',
  DATE '2023-05-01', 610000, NULL, 'S', 'Administrativo',
  (SELECT id_empleado FROM EMPLEADO WHERE rut_empleado='22222222-2'),
  (SELECT id_salud FROM SALUD WHERE nom_salud='Isapre Colmena'),
  (SELECT id_afp   FROM AFP   WHERE nom_afp='AFP Habitat')
);

INSERT INTO EMPLEADO
VALUES (
  SEQ_EMPLEADO.NEXTVAL, '77777777-7', 'Javiera', 'Pino', 'Rojas',
  DATE '2023-05-10', 650000, NULL, 'S', 'Administrativo',
  (SELECT id_empleado FROM EMPLEADO WHERE rut_empleado='11111111-1'),
  (SELECT id_salud FROM SALUD WHERE nom_salud='Fonasa'),
  (SELECT id_afp   FROM AFP   WHERE nom_afp='AFP Habitat')
);

INSERT INTO EMPLEADO
VALUES (
  SEQ_EMPLEADO.NEXTVAL, '88888888-8', 'Diego', 'Mella', 'Contreras',
  DATE '2023-05-12', 620000, NULL, 'S', 'Vendedor',
  (SELECT id_empleado FROM EMPLEADO WHERE rut_empleado='11111111-1'),
  (SELECT id_salud FROM SALUD WHERE nom_salud='Fonasa'),
  (SELECT id_afp   FROM AFP   WHERE nom_afp='AFP Cuprum')
);

INSERT INTO EMPLEADO
VALUES (
  SEQ_EMPLEADO.NEXTVAL, '99999999-9', 'Fernanda', 'Salas', 'Herrera',
  DATE '2023-05-18', 570000, NULL, 'S', 'Vendedor',
  (SELECT id_empleado FROM EMPLEADO WHERE rut_empleado='22222222-2'),
  (SELECT id_salud FROM SALUD WHERE nom_salud='Isapre Banmédica'),
  (SELECT id_afp   FROM AFP   WHERE nom_afp='AFP PlanVital')
);

INSERT INTO EMPLEADO
VALUES (
  SEQ_EMPLEADO.NEXTVAL, '10101010-0', 'Tomás', 'Vidal', 'Espinoza',
  DATE '2023-06-01', 530000, NULL, 'S', 'Vendedor',
  NULL,
  (SELECT id_salud FROM SALUD WHERE nom_salud='Fonasa'),
  (SELECT id_afp   FROM AFP   WHERE nom_afp='AFP Provida')
);

COMMIT;

-- ADMINISTRATIVO 
INSERT INTO ADMINISTRATIVO (id_empleado)
SELECT id_empleado
  FROM EMPLEADO
 WHERE tipo_empleado = 'Administrativo'
   AND NOT EXISTS (SELECT 1 FROM ADMINISTRATIVO a WHERE a.id_empleado = EMPLEADO.id_empleado);

-- VENDEDOR con comisiones válidas
INSERT INTO VENDEDOR (id_empleado, comision_venta)
SELECT id_empleado, 0.12 FROM EMPLEADO WHERE rut_empleado='33333333-3'  -- Verónica
  AND NOT EXISTS (SELECT 1 FROM VENDEDOR v WHERE v.id_empleado = EMPLEADO.id_empleado);

INSERT INTO VENDEDOR (id_empleado, comision_venta)
SELECT id_empleado, 0.11 FROM EMPLEADO WHERE rut_empleado='44444444-4'  -- Luis
  AND NOT EXISTS (SELECT 1 FROM VENDEDOR v WHERE v.id_empleado = EMPLEADO.id_empleado);

INSERT INTO VENDEDOR (id_empleado, comision_venta)
SELECT id_empleado, 0.12 FROM EMPLEADO WHERE rut_empleado='55555555-5'  -- Claudia
  AND NOT EXISTS (SELECT 1 FROM VENDEDOR v WHERE v.id_empleado = EMPLEADO.id_empleado);

INSERT INTO VENDEDOR (id_empleado, comision_venta)
SELECT id_empleado, 0.10 FROM EMPLEADO WHERE rut_empleado='88888888-8'  -- Diego
  AND NOT EXISTS (SELECT 1 FROM VENDEDOR v WHERE v.id_empleado = EMPLEADO.id_empleado);

INSERT INTO VENDEDOR (id_empleado, comision_venta)
SELECT id_empleado, 0.09 FROM EMPLEADO WHERE rut_empleado='99999999-9'  -- Fernanda
  AND NOT EXISTS (SELECT 1 FROM VENDEDOR v WHERE v.id_empleado = EMPLEADO.id_empleado);

INSERT INTO VENDEDOR (id_empleado, comision_venta)
SELECT id_empleado, 0.08 FROM EMPLEADO WHERE rut_empleado='10101010-0'  -- Tomás
  AND NOT EXISTS (SELECT 1 FROM VENDEDOR v WHERE v.id_empleado = EMPLEADO.id_empleado);

COMMIT;

-----------------------------
-- 5) VENTAS 
-----------------------------
INSERT INTO VENTA (id_venta, fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (5050, DATE '2023-05-12', 252990, 12,
        (SELECT id_empleado FROM EMPLEADO WHERE rut_empleado='88888888-8'));  -- Diego

INSERT INTO VENTA (id_venta, fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (5053, DATE '2023-10-23', 524990, 13,
        (SELECT id_empleado FROM EMPLEADO WHERE rut_empleado='10101010-0'));  -- Tomás

INSERT INTO VENTA (id_venta, fecha_venta, total_venta, cod_mpago, cod_empleado)
VALUES (5056, DATE '2023-02-17', 466990, 11,
        (SELECT id_empleado FROM EMPLEADO WHERE rut_empleado='44444444-4'));  -- Luis

COMMIT;
