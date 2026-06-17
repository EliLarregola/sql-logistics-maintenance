CREATE DATABASE IF NOT EXISTS logistica_mantenimiento;
USE logistica_mantenimiento;

CREATE TABLE IF NOT EXISTS camiones (
    id_camion INT PRIMARY KEY AUTO_INCREMENT,
    patente VARCHAR(20),
    marca VARCHAR(50),
    modelo VARCHAR(50),
    anio INT,
    id_interno VARCHAR(20),
    numero_chasis VARCHAR(100),
    numero_motor VARCHAR(100),
    vencimiento_habilitacion DATE,
    sucursal VARCHAR(100),
    compania_seguros VARCHAR(100),
    poliza VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS semis (
    id_semi INT PRIMARY KEY AUTO_INCREMENT,
    marca VARCHAR(50),
    modelo VARCHAR(100),
    anio INT,
    patente VARCHAR(20),
    id_interno VARCHAR(20),
    numero_chasis VARCHAR(100),
    sucursal VARCHAR(100),
    compania_seguros VARCHAR(100),
    poliza VARCHAR(50),
    vencimiento DATE
);

CREATE TABLE IF NOT EXISTS colaboradores (
    id_colaborador INT PRIMARY KEY AUTO_INCREMENT,
    nombre_completo VARCHAR(100),
    direccion VARCHAR(200),
    id_fiscal VARCHAR(30),
    sucursal VARCHAR(100),
    clase VARCHAR(50),
    tipo VARCHAR(50)
);


CREATE TABLE IF NOT EXISTS tipos_taller (
    id_tipo_taller INT PRIMARY KEY AUTO_INCREMENT,
    nombre_tipo VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS talleres (
    id_taller INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    id_tipo_taller INT,
    direccion VARCHAR(200),
    telefono VARCHAR(50),
    observaciones TEXT,
    FOREIGN KEY (id_tipo_taller) REFERENCES tipos_taller(id_tipo_taller)
);

CREATE TABLE IF NOT EXISTS casas_repuestos (
    id_casa_repuesto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(200),
    telefono VARCHAR(50),
    observaciones TEXT
);

CREATE TABLE IF NOT EXISTS repuestos (
    id_repuesto INT PRIMARY KEY AUTO_INCREMENT,
    nombre_repuesto VARCHAR(100) NOT NULL,
    categoria VARCHAR(100),
    marca VARCHAR(100),
    descripcion TEXT
);

CREATE TABLE IF NOT EXISTS mantenimientos (
    id_mantenimiento INT PRIMARY KEY AUTO_INCREMENT,
    id_camion INT NOT NULL,
    id_taller INT,
    fecha DATE NOT NULL,
    tipo_mantenimiento VARCHAR(100),
    descripcion TEXT,
    km_actual INT,
    costo_mano_obra DECIMAL(12,2),
    costo_total DECIMAL(12,2),
    observaciones TEXT,
    FOREIGN KEY (id_camion) REFERENCES camiones(id_camion),
    FOREIGN KEY (id_taller) REFERENCES talleres(id_taller)
);

CREATE TABLE IF NOT EXISTS mantenimiento_repuestos (
    id_mantenimiento_repuesto INT PRIMARY KEY AUTO_INCREMENT,
    id_mantenimiento INT NOT NULL,
    id_repuesto INT NOT NULL,
    id_casa_repuesto INT,
    cantidad INT,
    precio_unitario DECIMAL(12,2),
    precio_total DECIMAL(12,2),
    FOREIGN KEY (id_mantenimiento) REFERENCES mantenimientos(id_mantenimiento),
    FOREIGN KEY (id_repuesto) REFERENCES repuestos(id_repuesto),
    FOREIGN KEY (id_casa_repuesto) REFERENCES casas_repuestos(id_casa_repuesto)
);

CREATE TABLE IF NOT EXISTS cheques (
    id_cheque INT PRIMARY KEY AUTO_INCREMENT,
    numero_cheque VARCHAR(50),
    banco VARCHAR(100),
    titular VARCHAR(100),
    monto DECIMAL(12,2),
    fecha_emision DATE,
    fecha_vencimiento DATE,
    destinatario VARCHAR(100),
    concepto VARCHAR(200),
    observaciones TEXT
);

CREATE TABLE IF NOT EXISTS camion_colaborador (
    id_asignacion INT PRIMARY KEY AUTO_INCREMENT,
    id_camion INT NOT NULL,
    id_colaborador INT NOT NULL,
    fecha_inicio DATE,
    fecha_fin DATE,
    rol VARCHAR(50),
    observaciones TEXT,
    FOREIGN KEY (id_camion) REFERENCES camiones(id_camion),
    FOREIGN KEY (id_colaborador) REFERENCES colaboradores(id_colaborador)
);

CREATE TABLE IF NOT EXISTS calendario (
    fecha DATE PRIMARY KEY,
    anio INT,
    mes INT,
    nombre_mes VARCHAR(20),
    numero_semana INT,
    dia_mes INT,
    dia_semana VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS pagos (
    id_pago INT PRIMARY KEY AUTO_INCREMENT,
    id_cheque INT,
    id_mantenimiento INT,
    id_mantenimiento_repuesto INT,
    fecha_pago DATE NOT NULL,
    monto_pagado DECIMAL(12,2),
    concepto VARCHAR(200),
    observaciones TEXT,

    FOREIGN KEY (id_cheque) REFERENCES cheques(id_cheque),
    FOREIGN KEY (id_mantenimiento) REFERENCES mantenimientos(id_mantenimiento),
    FOREIGN KEY (id_mantenimiento_repuesto) REFERENCES mantenimiento_repuestos(id_mantenimiento_repuesto),
    FOREIGN KEY (fecha_pago) REFERENCES calendario(fecha)
);
