-- ==========================================================
-- SCRIPT DEFINITIVO - SISTEMA TIENDA INFORMÁTICA
-- ==========================================================

CREATE DATABASE IF NOT EXISTS tienda_informatica
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tienda_informatica;

DROP TABLE IF EXISTS detalle_venta;
DROP TABLE IF EXISTS venta;
DROP TABLE IF EXISTS producto;
DROP TABLE IF EXISTS cliente;
DROP TABLE IF EXISTS auditoria;
DROP TABLE IF EXISTS usuario;

-- 1. Tabla de Usuarios (AHORA CON FECHA DE REGISTRO)
CREATE TABLE usuario (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre_usuario VARCHAR(50) NOT NULL UNIQUE,
  clave VARCHAR(100) NOT NULL,
  rol VARCHAR(20) NOT NULL DEFAULT 'vendedor',
  activo TINYINT(1) NOT NULL DEFAULT 1,
  fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 2. Tabla de Auditoría
CREATE TABLE auditoria (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario VARCHAR(50) NOT NULL,
  accion VARCHAR(255) NOT NULL,
  fecha_hora DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 3. Tabla de Clientes
CREATE TABLE cliente (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(60) NOT NULL,
  apellido VARCHAR(60) NOT NULL,
  documento VARCHAR(20) NOT NULL UNIQUE,
  telefono VARCHAR(30) NOT NULL DEFAULT '',
  email VARCHAR(100) NOT NULL DEFAULT '',
  domicilio VARCHAR(150) NOT NULL DEFAULT '',
  activo TINYINT(1) NOT NULL DEFAULT 1
);

-- 4. Tabla de Productos
CREATE TABLE producto (
  id INT AUTO_INCREMENT PRIMARY KEY,
  codigo VARCHAR(30) NOT NULL UNIQUE,
  nombre VARCHAR(100) NOT NULL,
  descripcion VARCHAR(255) NOT NULL DEFAULT '',
  precio DECIMAL(12,2) NOT NULL,
  stock INT NOT NULL DEFAULT 0,
  activo TINYINT(1) NOT NULL DEFAULT 1
);

-- 5. Tabla de Ventas
CREATE TABLE venta (
  id INT AUTO_INCREMENT PRIMARY KEY,
  fecha DATE NOT NULL,
  cliente_id INT NOT NULL,
  total DECIMAL(12,2) NOT NULL,
  FOREIGN KEY (cliente_id) REFERENCES cliente(id)
);

-- 6. Tabla de Detalle de Venta
CREATE TABLE detalle_venta (
  id INT AUTO_INCREMENT PRIMARY KEY,
  venta_id INT NOT NULL,
  producto_id INT NOT NULL,
  cantidad INT NOT NULL,
  precio_unitario DECIMAL(12,2) NOT NULL,
  subtotal DECIMAL(12,2) NOT NULL,
  FOREIGN KEY (venta_id) REFERENCES venta(id),
  FOREIGN KEY (producto_id) REFERENCES producto(id)
);

-- 7. Datos iniciales
INSERT INTO usuario (nombre_usuario, clave, rol) VALUES ('admin', '1234', 'admin');
INSERT INTO usuario (nombre_usuario, clave, rol) VALUES ('vendedor', '1234', 'vendedor');

INSERT INTO cliente (nombre, apellido, documento, telefono, email, domicilio) 
VALUES ('Ana', 'Pérez', '30111222', '3511234567', 'ana@mail.com', 'Av. Colón 100');

INSERT INTO producto (codigo, nombre, descripcion, precio, stock) 
VALUES ('P001', 'Mouse USB', 'Mouse óptico 1200dpi', 8500.00, 20),
       ('P002', 'Teclado Mecánico', 'Teclado con switches azules', 45000.00, 10);