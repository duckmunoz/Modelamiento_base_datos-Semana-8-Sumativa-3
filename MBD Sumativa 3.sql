-- 1. CREACION TABLAS
--CREAR TABLA AUTOMOVIL
CREATE TABLE automovil (
    patente       CHAR(8) NOT NULL,
    annio         NUMBER(4) NOT NULL,
    cant_puertas  NUMBER(1) NOT NULL,
    km            NUMBER(6) NOT NULL,
    color         VARCHAR2(30) NOT NULL,
    cod_tipo_auto CHAR(3) NOT NULL,
    cod_modelo    NUMBER(5) NOT NULL,
    cod_marca     NUMBER(2) NOT NULL,
    cl_rut        NUMBER(8) NOT NULL,
    CONSTRAINT automovil_pk PRIMARY KEY ( patente ),
    CONSTRAINT automovil_fk_cliente FOREIGN KEY ( cl_rut )
        REFERENCES cliente ( rut ),
    CONSTRAINT automovil_fk_modelo FOREIGN KEY ( cod_modelo )
        REFERENCES modelo ( id_modelo ),
    CONSTRAINT automovil_fk_modelo FOREIGN KEY ( cod_marca )
        REFERENCES modelo ( marca_id ),
    CONSTRAINT automovil_fk_tipo FOREIGN KEY ( cod_tipo_auto )
        REFERENCES tipo_automovil ( id_tipo )
);

--CREAR TABLA TIPO_AUTOMOVIL
CREATE TABLE tipo_automovil (
    id_tipo     CHAR(3) NOT NULL,
    descripcion VARCHAR2(20) NOT NULL,
    CONSTRAINT tipo_automovil_ok PRIMARY KEY ( id_tipo )
);

--CREAR TABLA CLIENTE
CREATE TABLE cliente (
    rut      NUMBER(8) NOT NULL,
    dv       CHAR(1) NOT NULL,
    pnombre  VARCHAR2(20) NOT NULL,
    snombre  VARCHAR2(20),
    apaterno VARCHAR2(20) NOT NULL,
    amaterno VARCHAR2(20) NOT NULL,
    telefono VARCHAR2(12),
    email    VARCHAR2(40),
    tipo_cli CHAR(1) NOT NULL,
    CONSTRAINT cliente_pk PRIMARY KEY ( rut )
);

--CREAR TABLA ESTANDAR
CREATE TABLE estandar (
    cl_rut            NUMBER(8) NOT NULL,
    puntaje_finalidad NUMBER(10) NOT NULL,
    CONSTRAINT normal_pk PRIMARY KEY ( cl_rut ),
    CONSTRAINT normal_fk_cliente FOREIGN KEY ( cl_rut )
        REFERENCES cliente ( rut )
);

--CREAR TABLA PREMIUM
CREATE TABLE premium (
    cl_rut         NUMBER(8) NOT NULL,
    pesos_clientes NUMBER(10) NOT NULL,
    monto_credito  NUMBER(10),
    CONSTRAINT premium_pk PRIMARY KEY ( cl_rut ),
    CONSTRAINT premium_fk_cliente FOREIGN KEY ( cl_rut )
        REFERENCES cliente ( rut )
);

--CREAR TABLA MANTENCION
CREATE TABLE mantencion (
    num_mantencion NUMBER(4) NOT NULL,
    cod_sucursal   CHAR(3) NOT NULL,
    fecha_ingreso  DATE NOT NULL,
    fecha_salida   DATE,
    patente_auto   CHAR(8),
    cod_mecanico   NUMBER(5) NOT NULL,
    costo_total    NUMBER(7) NOT NULL,
    estado         VARCHAR2(15),
    CONSTRAINT mantencion_pk PRIMARY KEY ( num_mantencion ),
    CONSTRAINT mant_fk_automovil FOREIGN KEY ( patente_auto )
        REFERENCES automovil ( patente ),
    CONSTRAINT mant_fk_mecanico FOREIGN KEY ( cod_mecanico )
        REFERENCES mecanico ( cod_mecanico ),
    CONSTRAINT mant_fk_sucursal FOREIGN KEY ( cod_sucursal )
        REFERENCES sucursal ( id_sucursal )
);

--CREAR TABLA MECANICO
CREATE TABLE mecanico (
    cod_mecanico    NUMBER(5) NOT NULL,
    pnombre         VARCHAR2(20) NOT NULL,
    snombre         VARCHAR2(20) NOT NULL,
    aparterno       VARCHAR2(20) NOT NULL,
    amaterno        VARCHAR2(20) NOT NULL,
    bono_jefatura   NUMBER(10),
    sueldo          NUMBER(10) NOT NULL,
    monto_impuestos NUMBER(10) NOT NULL,
    cod_supervisor  NUMBER(5),
    CONSTRAINT mecanico_pk PRIMARY KEY ( cod_mecanico ),
    CONSTRAINT mecanico_fk_mecanico FOREIGN KEY ( cod_supervisor )
        REFERENCES mecanico ( cod_supervisor )
);

--CREAR TABLA SUCURSAL
CREATE TABLE sucursal (
    id_sucursal  CHAR(3) NOT NULL,
    nom_sucursal VARCHAR2(20) NOT NULL,
    calle        VARCHAR2(20) NOT NULL,
    num_calle    NUMBER(4) NOT NULL,
    cod_ciudad   NUMBER(3) NOT NULL,
    CONSTRAINT sucursal_pk PRIMARY KEY ( id_sucursal ),
    CONSTRAINT sucursal_fk_ciudad FOREIGN KEY ( cod_ciudad )
        REFERENCES ciudad ( id_ciudad )
);

--CREAR TABLA CIUDAD
CREATE TABLE ciudad (
    id_ciudad  NUMBER(3) NOT NULL,
    nom_ciudad VARCHAR2(30) NOT NULL,
    cod_pais   NUMBER(3) NOT NULL,
    CONSTRAINT ciudad_pk PRIMARY KEY ( id_ciudad ),
    CONSTRAINT ciudad_fk_pais FOREIGN KEY ( cod_pais )
        REFERENCES pais ( id_pais )
);

--CREAR TABLA PAIS
CREATE TABLE pais (
    id_pais  NUMBER(3) NOT NULL,
    nom_pais VARCHAR2(30) NOT NULL,
    CONSTRAINT pais_pk PRIMARY KEY ( id_pais )
);

--CREAR TABLA SERVICIO
CREATE TABLE servicio (
    id_servicio NUMBER(3) NOT NULL,
    descripcion VARCHAR2(100) NOT NULL,
    costo       NUMBER(7) NOT NULL,
    CONSTRAINT servicio_pk PRIMARY KEY ( id_servicio )
);

--CREATE TABLA DETALLE_SERVICIO
CREATE TABLE detalle_servicio (
    mantencion_num NUMBER(4) NOT NULL,
    cod_servicio   NUMBER(3) NOT NULL,
    descuento_serv NUMBER(4, 3) NOT NULL,
    cantidad       NUMBER(3) NOT NULL,
    CONSTRAINT detalle_servicio_pk PRIMARY KEY ( mantencion_num,
                                                 cod_servicio ),
    CONSTRAINT det_serv_fk_mantencion FOREIGN KEY ( mantencion_num )
        REFERENCES mantencion ( num_mantencion ),
    CONSTRAINT det_serv_fk_servicio FOREIGN KEY ( cod_servicio )
        REFERENCES servicio ( id_servicio )
);

--CREAR TABLA MODELO
CREATE TABLE modelo (
    id_modelo  NUMBER(5) NOT NULL,
    marca_id   NUMBER(2) NOT NULL,
    descipcion VARCHAR2(20) NOT NULL,
    CONSTRAINT modelo_pk PRIMARY KEY ( id_modelo,
                                       marca_id ),
    CONSTRAINT modelo_fk_marca FOREIGN KEY ( marca_id )
        REFERENCES marca ( id_marca )
);

--CREAR TABLA MARCA
CREATE TABLE marca (
    id_marca    NUMBER(2) NOT NULL,
    descripcion VARCHAR2(20) NOT NULL,
    CONSTRAINT marca_pk PRIMARY KEY ( id_marca )
);

-- 2. RESTRICCIONES CON ALTER TABLE

ALTER TABLE pais MODIFY
    id_pais NUMBER(3)
        GENERATED ALWAYS AS IDENTITY ( START WITH 9 INCREMENT BY 3 )
    NOT NULL;

ALTER TABLE mecanico MODIFY
    cod_mecanico NUMBER(5)
        GENERATED ALWAYS AS IDENTITY ( START WITH 460 INCREMENT BY 7 )
    NOT NULL;

ALTER TABLE mantencion DROP COLUMN costo_total;

ALTER TABLE mantencion DROP CONSTRAINT mantencion_pk;

ALTER TABLE mantencion ADD CONSTRAINT mantencion_pk PRIMARY KEY ( num_mantencion,
                                                                  cod_sucursal );

ALTER TABLE detalle_servicio DROP CONSTRAINT det_serv_fk_mantencion;

ALTER TABLE detalle_servicio
    ADD CONSTRAINT det_serv_fk_mantencion FOREIGN KEY ( mantencion_num )
        REFERENCES mantencion ( num_mantencion );

ALTER TABLE cliente ADD CONSTRAINT cliente_email_unique UNIQUE ( email );

ALTER TABLE cliente
    ADD CONSTRAINT cliente_dv_check
        CHECK ( dv IN ( '0', '1', '2', '3', '4',
                        '5', '6', '7', '8', '9',
                        'K' ) );

ALTER TABLE mecanico ADD CONSTRAINT mecanico_sueldo_check CHECK ( sueldo >= 510000 );

ALTER TABLE mantencion
    ADD CONSTRAINT mantencion_estado_check
        CHECK ( estado IN ( 'Reserva', 'Ingresado', 'Entregado', 'Anulado' ) );

-- 3. SECUENCIAS PARA POBLAMIENTO
CREATE SEQUENCE seq_servicio START WITH 400 INCREMENT BY 2;

CREATE SEQUENCE seq_ciudad START WITH 165 INCREMENT BY 5;

-- 4. POBLAMIENTO COMPLETO (datos de ejemplo)
INSERT INTO pais VALUES ( 1,
                          'Chile' );

INSERT INTO pais VALUES ( 2,
                          'Argentina' );

INSERT INTO pais VALUES ( 3,
                          'Peru' );

INSERT INTO ciudad VALUES ( seq_ciudad.NEXTVAL,
                            'Santiago',
                            1 );

INSERT INTO ciudad VALUES ( seq_ciudad.NEXTVAL,
                            'Valparaiso',
                            1 );

INSERT INTO ciudad VALUES ( seq_ciudad.NEXTVAL,
                            'Concepcion',
                            1 );

INSERT INTO ciudad VALUES ( seq_ciudad.NEXTVAL,
                            'Buenos Aires',
                            2 );

INSERT INTO sucursal VALUES ( 'S01',
                              'Taller Central',
                              'Avenida Siempre Viva',
                              1234,
                              165 );

INSERT INTO sucursal VALUES ( 'S02',
                              'Taller Norte',
                              'Calle Los Pinos',
                              567,
                              165 );

INSERT INTO marca VALUES ( 1,
                           'Toyota' );

INSERT INTO marca VALUES ( 2,
                           'Hyundai' );

INSERT INTO marca VALUES ( 3,
                           'Ford' );

INSERT INTO tipo_automovil VALUES ( 'SED',
                                    'Sedan' );

INSERT INTO tipo_automovil VALUES ( 'SUV',
                                    'SUV' );

INSERT INTO modelo VALUES ( 101,
                            1,
                            'Corolla' );

INSERT INTO modelo VALUES ( 102,
                            1,
                            'Hilux' );

INSERT INTO cliente VALUES ( 12345678,
                             '1',
                             'Juan',
                             'Carlos',
                             'Perez',
                             'Gonzalez',
                             '912345678',
                             'juan@email.com',
                             'P' );

INSERT INTO cliente VALUES ( 87654321,
                             '2',
                             'Maria',
                             NULL,
                             'Lopez',
                             'Rojas',
                             '998765432',
                             'maria@email.com',
                             'E' );

INSERT INTO automovil VALUES ( 'ABC1234',
                               2020,
                               4,
                               45000,
                               'Blanco',
                               'SED',
                               101,
                               12345678 );

INSERT INTO automovil VALUES ( 'XYZ5678',
                               2019,
                               5,
                               32000,
                               'Negro',
                               'SUV',
                               201,
                               87654321 );

INSERT INTO mecanico (
    pnombre,
    snombre,
    aparterno,
    amaterno,
    sueldo,
    monto_impuestos
) VALUES ( 'Pedro',
           'Gomez',
           'Martinez',
           'Hernandez',
           1200000,
           180000 );

INSERT INTO mecanico (
    pnombre,
    snombre,
    aparterno,
    amaterno,
    sueldo,
    monto_impuestos,
    cod_supervisor
) VALUES ( 'Ana',
           'Silva',
           'Torres',
           'Ramos',
           950000,
           140000,
           460 );

INSERT INTO servicio VALUES ( seq_servicio.NEXTVAL,
                              'Cambio de aceite',
                              45000 );

INSERT INTO servicio VALUES ( seq_servicio.NEXTVAL,
                              'Alineación y balanceo',
                              65000 );

INSERT INTO mantencion VALUES ( 1001,
                                'S01',
                                sysdate,
                                NULL,
                                'ABC1234',
                                460,
                                'Reserva' );

INSERT INTO mantencion VALUES ( 1002,
                                'S02',
                                sysdate - 1,
                                sysdate,
                                'XYZ5678',
                                467,
                                'Entregado' );

INSERT INTO detalle_servicio VALUES ( 1001,
                                      400,
                                      0.05,
                                      1 );

COMMIT;


-- INFORMES

-- INFORME 1: Mecánicos con rebaja impuestos
SELECT
    '=== INFORME 1 ===' AS titulo
FROM
    dual;

SELECT
    cod_mecanico                              AS "ID MECANICO",
    pnombre
    || ' '
    || aparterno                              AS "NOMBRE MECANICO",
    sueldo                                    AS "SALARIO",
    monto_impuestos                           AS "IMPUESTO ACTUAL",
    round(monto_impuestos * 0.8, 0)           AS "IMPUESTO REBAJADO",
    round(sueldo -(monto_impuestos * 0.8), 0) AS "SUELDO CON REBAJA IMPUESTOS"
FROM
    mecanico
WHERE
    bono_jefatura IS NULL
    AND monto_impuestos < 40000
ORDER BY
    monto_impuestos DESC,
    aparterno ASC;

-- INFORME 2: Ajuste salarial 5%
SELECT
    '=== INFORME 2 ===' AS titulo
FROM
    dual;

SELECT
    cod_mecanico            AS "IDENTIFICADOR",
    pnombre
    || ' '
    || snombre
    || ' '
    || aparterno            AS "MECANICO",
    sueldo                  AS "SALARIO ACTUAL",
    round(sueldo * 0.05, 0) AS "AJUSTE",
    round(sueldo * 1.05, 0) AS "SUELDO_REAJUSTADO"
FROM
    mecanico
WHERE
    sueldo BETWEEN 600000 AND 900000
    OR cod_supervisor IS NULL
ORDER BY
    sueldo ASC,
    pnombre
    || ' '
    || snombre
    || ' '
    || aparterno DESC;