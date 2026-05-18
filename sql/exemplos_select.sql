-- Consultas mais simples para testar no Oracle SQL Developer

-- Mostrar todos os registros da tabela
SELECT *
FROM SENSORES;

-- Mostrar somente algumas colunas principais
SELECT farm_id, region, crop_type, temperature_c, soil_moisture
FROM SENSORES;

-- Contar quantos registros foram importados
SELECT COUNT(*) AS total_registros
FROM SENSORES;

-- Ver a media de temperatura dos sensores
SELECT AVG(temperature_c) AS temperatura_media
FROM SENSORES;

-- Ver as culturas cadastradas
SELECT DISTINCT crop_type
FROM SENSORES;

-- Mostrar os registros com maior produtividade primeiro
SELECT farm_id, crop_type, region, yield_kg_per_hectare
FROM SENSORES
ORDER BY yield_kg_per_hectare DESC;
