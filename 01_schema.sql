ALTER SESSION SET NLS_DATE_FORMAT = 'YYYY-MM-DD';

CREATE TABLE REGION (
  id_region   NUMBER(4)     NOT NULL,
  nom_region  VARCHAR2(255) NOT NULL,
  CONSTRAINT REGION_PK PRIMARY KEY (id_region)
);

CREATE TABLE COMUNA (
  id_comuna   NUMBER(4)     NOT NULL,
  nom_comuna  VARCHAR2(100) NOT NULL,
  cod_region  NUMBER(4)     NOT NULL,
  CONSTRAINT COMUNA_PK PRIMARY KEY (id_comuna),
  CONSTRAINT COMUNA_FK_REGION FOREIGN KEY (cod_region)
    REFERENCES REGION(id_region)
);

CREATE TABLE PROVEEDOR (
  id_proveedor     NUMBER(5)      NOT NULL,
  nombre_proveedor VARCHAR2(150)  NOT NULL,
  rut_proveedor    VARCHAR2(10)   NOT NULL,
  telefono         VARCHAR2(10),
  email            VARCHAR2(120),
  direccion        VARCHAR2(200),
  cod_comuna       NUMBER(4)      NOT NULL,
  CONSTRAINT PROVEEDOR_PK PRIMARY KEY (id_proveedor),
  CONSTRAINT PROVEEDOR_FK_COMUNA FOREIGN KEY (cod_comuna)
    REFERENCES COMUNA(id_comuna)
);

CREATE TABLE MARCA (
  id_marca     NUMBER(3)    NOT NULL,
  nombre_marca VARCHAR2(25) NOT NULL,
  CONSTRAINT MARCA_PK PRIMARY KEY (id_marca)
);

CREATE TABLE CATEGORIA (
  id_categoria     NUMBER(3)     NOT NULL,
  nombre_categoria VARCHAR2(255) NOT NULL,
  CONSTRAINT CATEGORIA_PK PRIMARY KEY (id_categoria)
);

CREATE TABLE PRODUCTO (
  id_producto     NUMBER(4)      NOT NULL,
  nombre_producto VARCHAR2(100)  NOT NULL,
  precio_unitario NUMBER(10,2)   NOT NULL,
  origen_nacional CHAR(1)        NOT NULL,   -- 'S'/'N'
  stock_minimo    NUMBER(3)      NOT NULL,
  activo          CHAR(1)        NOT NULL,   -- 'S'/'N'
  cod_marca       NUMBER(3)      NOT NULL,
  cod_categoria   NUMBER(3)      NOT NULL,
  cod_proveedor   NUMBER(5)      NOT NULL,
  CONSTRAINT PRODUCTO_PK PRIMARY KEY (id_producto),
  CONSTRAINT PRODUCTO_FK_MARCA     FOREIGN KEY (cod_marca)     REFERENCES MARCA(id_marca),
  CONSTRAINT PRODUCTO_FK_CATEGORIA FOREIGN KEY (cod_categoria) REFERENCES CATEGORIA(id_categoria),
  CONSTRAINT PRODUCTO_FK_PROVEEDOR FOREIGN KEY (cod_proveedor) REFERENCES PROVEEDOR(id_proveedor)
);

CREATE TABLE SALUD (
  id_salud  NUMBER(4)    NOT NULL,
  nom_salud VARCHAR2(40) NOT NULL,
  CONSTRAINT SALUD_PK PRIMARY KEY (id_salud)
);

CREATE TABLE AFP (
  id_afp  NUMBER(5)      NOT NULL,
  nom_afp VARCHAR2(255)  NOT NULL,
  CONSTRAINT AFP_PK PRIMARY KEY (id_afp)
);

CREATE TABLE MEDIO_PAGO (
  id_mpago     NUMBER(3)    NOT NULL,
  nombre_mpago VARCHAR2(50) NOT NULL,
  CONSTRAINT MEDIO_PAGO_PK PRIMARY KEY (id_mpago)
);

CREATE TABLE EMPLEADO (
  id_empleado        NUMBER(4)     NOT NULL,
  rut_empleado       VARCHAR2(10)  NOT NULL,
  nombre_empleado    VARCHAR2(25)  NOT NULL,
  apellido_paterno   VARCHAR2(25)  NOT NULL,
  apellido_materno   VARCHAR2(25)  NOT NULL,
  fecha_contratacion DATE          NOT NULL,
  sueldo_base        NUMBER(10)    NOT NULL,
  bono_jefatura      NUMBER(10),
  activo             CHAR(1)       NOT NULL,   -- 'S'/'N'
  tipo_empleado      VARCHAR2(25)  NOT NULL,   -- 'Administrativo'/'Vendedor'
  cod_empleado       NUMBER(4),
  cod_salud          NUMBER(4)     NOT NULL,
  cod_afp            NUMBER(5)     NOT NULL,
  CONSTRAINT EMPLEADO_PK PRIMARY KEY (id_empleado),
  CONSTRAINT EMPLEADO_FK_EMPLEADO FOREIGN KEY (cod_empleado) REFERENCES EMPLEADO(id_empleado),
  CONSTRAINT EMPLEADO_FK_SALUD    FOREIGN KEY (cod_salud)    REFERENCES SALUD(id_salud),
  CONSTRAINT EMPLEADO_FK_AFP      FOREIGN KEY (cod_afp)      REFERENCES AFP(id_afp)
);

CREATE TABLE ADMINISTRATIVO (
  id_empleado NUMBER(4) NOT NULL,
  CONSTRAINT ADMINISTRATIVO_PK PRIMARY KEY (id_empleado),
  CONSTRAINT ADMIN_FK_EMPLEADO FOREIGN KEY (id_empleado) REFERENCES EMPLEADO(id_empleado)
);

CREATE TABLE VENDEDOR (
  id_empleado    NUMBER(4)   NOT NULL,
  comision_venta NUMBER(5,2) NOT NULL,
  CONSTRAINT VENDEDOR_PK PRIMARY KEY (id_empleado),
  CONSTRAINT VENDEDOR_FK_EMPLEADO FOREIGN KEY (id_empleado) REFERENCES EMPLEADO(id_empleado)
);

CREATE TABLE VENTA (
  id_venta     NUMBER(4)  NOT NULL,
  fecha_venta  DATE       NOT NULL,
  total_venta  NUMBER(10) NOT NULL,
  cod_mpago    NUMBER(3)  NOT NULL,
  cod_empleado NUMBER(4)  NOT NULL,
  CONSTRAINT VENTA_PK PRIMARY KEY (id_venta),
  CONSTRAINT VENTA_FK_EMPLEADO   FOREIGN KEY (cod_empleado) REFERENCES EMPLEADO(id_empleado),
  CONSTRAINT VENTA_FK_MEDIO_PAGO FOREIGN KEY (cod_mpago)    REFERENCES MEDIO_PAGO(id_mpago)
);

CREATE TABLE DETALLE_VENTA (
  cod_venta    NUMBER(4) NOT NULL,
  cod_producto NUMBER(4) NOT NULL,
  cantidad     NUMBER(6) NOT NULL,
  CONSTRAINT DETALLE_VENTA_PK PRIMARY KEY (cod_venta, cod_producto),
  CONSTRAINT DET_VENTA_FK_VENTA    FOREIGN KEY (cod_venta)    REFERENCES VENTA(id_venta),
  CONSTRAINT DET_VENTA_FK_PRODUCTO FOREIGN KEY (cod_producto) REFERENCES PRODUCTO(id_producto)
);
