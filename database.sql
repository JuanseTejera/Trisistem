-- =====================================================
-- Script de creación completa de la base de datos
-- Sistema: Trisistem Store
-- Base de datos: trisistem_store
-- =====================================================

-- Eliminar la base de datos si existe (CUIDADO: Esto borrará todos los datos)
-- DROP DATABASE IF EXISTS trisistem_store;

-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS trisistem_store 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

-- Usar la base de datos
USE trisistem_store;

-- =====================================================
-- TABLA: users
-- Descripción: Almacena información de usuarios del sistema
-- =====================================================
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NULL COMMENT 'Nombre de usuario (opcional)',
  email VARCHAR(120) NULL COMMENT 'Correo electrónico del usuario',
  password_sha256 CHAR(64) NOT NULL COMMENT 'Contraseña encriptada con SHA-256',
  role ENUM('usuario','administrador') NOT NULL DEFAULT 'usuario' COMMENT 'Rol del usuario en el sistema',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT 'Fecha de creación del registro',
  UNIQUE KEY unique_username (username),
  UNIQUE KEY unique_email (email),
  INDEX idx_role (role),
  INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- TABLA: products
-- Descripción: Almacena información de productos de la tienda
-- =====================================================
CREATE TABLE IF NOT EXISTS products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL COMMENT 'Nombre del producto',
  category ENUM('accessories') NOT NULL COMMENT 'Categoría del producto',
  status ENUM('activo','pausado','agotado') NOT NULL DEFAULT 'activo' COMMENT 'Estado del producto',
  price DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Precio del producto',
  currency ENUM('USD','UYU') NOT NULL DEFAULT 'USD' COMMENT 'Moneda del precio',
  discount DECIMAL(5,2) NOT NULL DEFAULT 0.00 COMMENT 'Porcentaje de descuento (0-100)',
  stock INT NOT NULL DEFAULT 0 COMMENT 'Cantidad disponible en stock',
  img VARCHAR(500) NOT NULL COMMENT 'URL de la imagen del producto',
  details TEXT NULL COMMENT 'Detalles adicionales del producto en formato HTML',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT 'Fecha de creación del registro',
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Fecha de última actualización',
  INDEX idx_category (category),
  INDEX idx_status (status),
  INDEX idx_price (price),
  INDEX idx_created_at (created_at),
  INDEX idx_status_category (status, category)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================
-- DATOS INICIALES: users
-- Usuarios por defecto del sistema
-- =====================================================
INSERT IGNORE INTO users (username, email, password_sha256, role)
VALUES
  ('admin', NULL, '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'administrador'),
  ('admin_demo', NULL, 'ac9689e2272427085e35b9d3e3e8bed88cb3434828b43b86fc0596cad4c6e270', 'administrador'),
  ('usuario_demo', 'usuario@demo.com', '3a7bd3e2360a3d80f65a59b3f7b4d3d8f2e53d6b1a85a6b4f6e9f9d6e4b1d3b1', 'usuario');

-- =====================================================
-- DATOS INICIALES: products
-- Productos de ejemplo para la tienda
-- =====================================================
INSERT INTO products (name, category, status, price, currency, discount, stock, img, details) VALUES
  ('Laptop Ultrabook Pro 14"', 'accessories', 'activo', 1399.00, 'USD', 0.00, 12, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600', '<li>Procesador Intel i7</li><li>16GB RAM</li><li>SSD 512GB</li>'),
  ('Monitor 27" 2K 165Hz', 'accessories', 'activo', 399.00, 'USD', 0.00, 8, 'https://images.unsplash.com/photo-1517059224940-d4af9eec41e5?w=600', '<li>Panel IPS</li><li>165Hz</li><li>1ms</li>'),
  ('Teclado Mecánico RGB', 'accessories', 'activo', 129.00, 'USD', 0.00, 25, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600', '<li>Switches silenciosos</li><li>RGB</li>'),
  ('Auriculares Inalámmricos ANC', 'accessories', 'activo', 199.00, 'USD', 0.00, 15, 'https://images.unsplash.com/photo-1518444028781-03a2b454c9a2?w=600', '<li>Cancelación activa</li><li>Bluetooth 5.2</li>');

-- =====================================================
-- FIN DEL SCRIPT
-- =====================================================
