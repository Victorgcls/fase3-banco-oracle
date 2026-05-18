# Pasta de prints

Nesta pasta devem ser colocados os prints reais do Oracle SQL Developer.

Os prints que vou usar na entrega são:

1. `01_conexao_oracle.png`
   - Tela mostrando a conexão criada ou conectada no Oracle.

2. `03_tabela_criada.png`
   - Tela mostrando a tabela `SENSORES` criada no Oracle.

3. `04_select_funcionando.png`
   - Tela mostrando o comando abaixo funcionando:

```sql
SELECT * FROM SENSORES;
```

4. `05_count_total.png`
   - Tela mostrando a consulta de contagem:

```sql
SELECT COUNT(*) AS total_registros
FROM SENSORES;
```

5. `06_media_temperatura.png`
   - Tela mostrando a consulta de media de temperatura:

```sql
SELECT AVG(temperature_c) AS temperatura_media
FROM SENSORES;
```

6. `07_group_by_cultura.png`
   - Tela mostrando agrupamento por cultura:

```sql
SELECT crop_type, COUNT(*) AS quantidade
FROM SENSORES
GROUP BY crop_type;
```

7. `08_filtro_chuva.png`
   - Tela mostrando filtro de chuva:

```sql
SELECT *
FROM SENSORES
WHERE rainfall_mm > 100;
```

Observação: o print da tela de importação não foi salvo, mas a importação é comprovada pelos prints da tabela criada e do `SELECT * FROM SENSORES;` retornando 10 registros.
