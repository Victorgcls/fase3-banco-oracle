-- Consultas SQL usadas na entrega obrigatoria da Fase 3
-- Tabela principal: SENSORES

-- 1) Conferir todos os dados importados
SELECT *
FROM SENSORES;

-- 2) Contar o total de registros
SELECT COUNT(*) AS total_registros
FROM SENSORES;

-- 3) Calcular a media de temperatura
SELECT AVG(temperature_c) AS temperatura_media
FROM SENSORES;

-- 4) Calcular a media de umidade do solo
SELECT AVG(soil_moisture) AS media_umidade_solo
FROM SENSORES;

-- 5) Quantidade de registros por cultura
SELECT crop_type, COUNT(*) AS quantidade
FROM SENSORES
GROUP BY crop_type;

-- 6) Quantidade de registros por regiao
SELECT region, COUNT(*) AS quantidade
FROM SENSORES
GROUP BY region;

-- 7) Registros com chuva acima de 100 mm
SELECT *
FROM SENSORES
WHERE rainfall_mm > 100;

-- 8) Registros por tipo de irrigacao
SELECT irrigation_type, COUNT(*) AS quantidade
FROM SENSORES
GROUP BY irrigation_type;

-- 9) Filtrar registros com irrigacao por gotejamento
SELECT *
FROM SENSORES
WHERE irrigation_type = 'Gotejamento';

-- 10) Ordenar pela maior produtividade
SELECT *
FROM SENSORES
ORDER BY yield_kg_per_hectare DESC;
