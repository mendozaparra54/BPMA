SET DEFINE OFF;

CREATE TABLE TB_CLIENTE(
    id_cliente NUMBER,
    tipo_documento VARCHAR2(20),
    nro_documento VARCHAR2(20),
    nombres VARCHAR2(100),
    apellidos VARCHAR2(100),
    fecha_nacimiento DATE,
    sexo CHAR(1),
    email VARCHAR2(150),
    telefono VARCHAR2(20),
    fecha_registro DATE,
    estado VARCHAR2(20)
);

CREATE TABLE TB_CATEGORIA_PRODUCTO(
    id_categoria NUMBER,
    nombre_categoria VARCHAR2(100),
    descripcion VARCHAR2(300),
    estado VARCHAR2(20)
);

CREATE TABLE TB_PRODUCTO(
    id_producto NUMBER,
    nombre_producto VARCHAR2(100),
    tipo_producto VARCHAR2(50),
    categoria NUMBER,
    descripcion VARCHAR2(300),
    estado VARCHAR2(20)
);

CREATE TABLE TB_CUENTA(
    id_cuenta NUMBER,
    id_cliente NUMBER,
    id_producto NUMBER,
    nro_cuenta VARCHAR2(30),
    moneda VARCHAR2(10),
    fecha_apertura DATE,
    saldo_actual NUMBER(18, 2),
    estado VARCHAR2(20)
);

CREATE TABLE TB_DISPOSITIVO(
    id_dispositivo NUMBER,
    id_cliente NUMBER,
    tipo_dispositivo VARCHAR2(50),
    modelo VARCHAR2(100),
    sistema_operativo VARCHAR2(100),
    navegador VARCHAR2(100),
    id_dispositivo_unico VARCHAR2(100),
    estado VARCHAR2(20)
);

CREATE TABLE TB_CANAL(
    id_login NUMBER,
    id_cliente NUMBER,
    id_dispositivo NUMBER,
    id_canal NUMBER,
    fecha_hora_login TIMESTAMP,
    ip VARCHAR2(50),
    resultado VARCHAR2(20)
);

CREATE TABLE TB_TRANSFERENCIA(
    id_transferencia NUMBER,
    id_cuenta_origen NUMBER,
    id_cuenta_destino NUMBER,
    fecha_hora TIMESTAMP,
    monto NUMBER(18,2),
    moneda VARCHAR2(10),
    tipo_transferencia VARCHAR2(50),
    canal VARCHAR2(50),
    estado VARCHAR2(20)
);

CREATE TABLE TB_PAGO(
    id_pago NUMBER,
    id_cuenta NUMBER,
    tipo_pago VARCHAR2(50),
    servicio_empresa VARCHAR2(100),
    nro_referencia VARCHAR2(50),
    fecha_hora TIMESTAMP,
    monto NUMBER(18,2),
    moneda VARCHAR2(10),
    estado VARCHAR2(20)
);

CREATE TABLE TB_SESION(
    id_sesion NUMBER,
    id_login NUMBER,
    fecha_hora_inicio   TIMESTAMP,
    fecha_hora_fin      TIMESTAMP,
    duracion_seg        NUMBER,
    estado              VARCHAR2(20)
);

CREATE TABLE TB_TIPO_EVENTO(
    id_tipo_evento NUMBER,
    nombre_evento VARCHAR2(100),
    categoria VARCHAR2(100),
    descripcion VARCHAR2(300),
    estado VARCHAR2(20)
);

CREATE TABLE TB_EVENTO(
    id_evento NUMBER,
    id_sesion NUMBER,
    id_tipo_evento NUMBER,
    fecha_hora TIMESTAMP,
    descripcion VARCHAR2(300),
    detalles CLOB,
    ip_origen VARCHAR2(50)
);

CREATE TABLE TB_RECLAMO(
    id_reclamo NUMBER,
    id_cliente NUMBER,
    fecha_hora TIMESTAMP,
    tipo_reclamo VARCHAR2(100),
    descripcion CLOB,
    estado VARCHAR2(20),
    fecha_respuesta TIMESTAMP
);