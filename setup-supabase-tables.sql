-- ========================================
-- SQL PARA CONFIGURAR TRIGGERS EN SUPABASE
-- EJECUTAR DESPUÉS DEL DESPLIEGUE EN RAILWAY
-- ========================================

-- Este archivo contiene los triggers necesarios para la sincronización
-- Ejecutar en Supabase SQL Editor después de que Railway esté funcionando

-- 1. CREAR TABLAS DE APLICACIÓN SI NO EXISTEN
CREATE TABLE IF NOT EXISTS country (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS province (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country_id INTEGER REFERENCES country(id),
    code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS city (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    province_id INTEGER REFERENCES province(id),
    code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS category (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS unit_measure (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    symbol VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS branch (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address TEXT,
    city_id INTEGER REFERENCES city(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. INSERTAR DATOS DE PRUEBA
INSERT INTO country (name, code) VALUES 
('Colombia', 'CO'),
('Venezuela', 'VE'),
('Ecuador', 'EC')
ON CONFLICT (id) DO NOTHING;

INSERT INTO province (name, country_id, code) VALUES 
('Antioquia', 1, 'ANT'),
('Cundinamarca', 1, 'CUN'),
('Valle del Cauca', 1, 'VAL')
ON CONFLICT (id) DO NOTHING;

INSERT INTO city (name, province_id, code) VALUES 
('Medellín', 1, 'MED'),
('Bogotá', 2, 'BOG'),
('Cali', 3, 'CAL')
ON CONFLICT (id) DO NOTHING;

INSERT INTO category (name, description) VALUES 
('Electrónicos', 'Productos electrónicos y tecnológicos'),
('Ropa', 'Vestimenta y accesorios'),
('Hogar', 'Artículos para el hogar')
ON CONFLICT (id) DO NOTHING;

INSERT INTO unit_measure (name, symbol) VALUES 
('Unidad', 'UN'),
('Kilogramo', 'KG'),
('Metro', 'M')
ON CONFLICT (id) DO NOTHING;

INSERT INTO branch (name, address, city_id) VALUES 
('Sucursal Centro', 'Calle 50 #45-30', 1),
('Sucursal Norte', 'Carrera 80 #30-20', 1),
('Sucursal Bogotá', 'Avenida 68 #25-10', 2)
ON CONFLICT (id) DO NOTHING;

-- 3. VERIFICAR QUE LAS TABLAS SYMMETRIC EXISTEN
-- (Se crean automáticamente cuando inicia SymmetricDS)
SELECT table_name FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_name LIKE 'sym_%'
ORDER BY table_name;
