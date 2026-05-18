-- Criacao da tabela principal do projeto FarmTech Solutions - Fase 3
-- Tabela usada para importar os dados do CSV no Oracle SQL Developer

CREATE TABLE SENSORES (
    farm_id NUMBER,
    region VARCHAR2(100),
    crop_type VARCHAR2(100),
    soil_moisture NUMBER(6,2),
    soil_ph NUMBER(4,2),
    temperature_c NUMBER(5,2),
    rainfall_mm NUMBER(7,2),
    humidity NUMBER(6,2),
    sunlight_hours NUMBER(5,2),
    irrigation_type VARCHAR2(100),
    fertilizer_type VARCHAR2(100),
    sensor_date DATE,
    yield_kg_per_hectare NUMBER(10,2)
);
