# FarmTech Solutions - Fase 3: Banco de Dados Estruturado

Este repositório foi criado para a entrega obrigatória da Fase 3 do projeto FarmTech Solutions.

O objetivo principal é mostrar que os dados de sensores agrícolas foram organizados em um arquivo CSV, importados para um banco Oracle pelo Oracle SQL Developer e consultados usando comandos SQL.

Nesta entrega eu fiz somente a parte obrigatória de banco de dados. Não foi feito dashboard, machine learning, Streamlit, Dash, notebook ou qualquer parte do Programa Ir Além.

## Contexto do projeto

A FarmTech Solutions é um projeto voltado para o uso de tecnologia no campo. Nesta fase, a ideia é trabalhar com dados de sensores de uma fazenda, como umidade do solo, temperatura, chuva, tipo de cultura e produtividade.

Esses dados devem ser importados para uma tabela no Oracle para depois serem consultados com SQL. Assim, é possível verificar os registros, fazer médias, contagens, filtros e agrupamentos simples.

## Ferramentas utilizadas

- Oracle SQL Developer
- Banco de dados Oracle
- Arquivo CSV com dados dos sensores
- Scripts SQL
- Git e GitHub
- VS Code

## Organização das pastas

```text
fase3-banco-oracle/
|
|-- README.md
|-- dados/
|   |-- SENSORES.csv
|   |-- README.md
|
|-- sql/
|   |-- criar_tabela.sql
|   |-- consultas.sql
|   |-- exemplos_select.sql
|
|-- prints/
|   |-- README.md
|
|-- .gitignore
```

## Arquivo CSV

O arquivo CSV fica dentro da pasta `dados/`.

Foi criado um arquivo base para importacao:

```text
SENSORES.csv
```

Se voce ja tiver o CSV real da Fase 2, pode substituir esse arquivo, mantendo os nomes das colunas para facilitar a importacao no Oracle.

As colunas consideradas neste projeto são:

- `farm_id`
- `region`
- `crop_type`
- `soil_moisture`
- `soil_ph`
- `temperature_c`
- `rainfall_mm`
- `humidity`
- `sunlight_hours`
- `irrigation_type`
- `fertilizer_type`
- `sensor_date`
- `yield_kg_per_hectare`

## Tabela principal

O nome usado para a tabela no Oracle foi:

```sql
SENSORES
```

O script de criação da tabela está em:

```text
sql/criar_tabela.sql
```

## Passo a passo resumido da importação no Oracle SQL Developer

1. Abrir o Oracle SQL Developer.
2. Criar uma conexão usando o usuário, senha, host, porta e SID informados no enunciado.
3. Testar a conexão e conectar no banco.
4. Clicar com o botão direito em Tabelas e escolher a opção de importar dados.
5. Selecionar o arquivo CSV dentro da pasta `dados/`.
6. Definir o nome da tabela como `SENSORES`.
7. Conferir se as colunas do CSV estão corretas.
8. Finalizar a importação.
9. Rodar o comando:

```sql
SELECT * FROM SENSORES;
```

10. Tirar os prints para colocar na pasta `prints/`.

## Exemplos de consultas SQL

Conferir todos os dados:

```sql
SELECT * FROM SENSORES;
```

Contar o total de registros:

```sql
SELECT COUNT(*) AS total_registros
FROM SENSORES;
```

Calcular a média de temperatura:

```sql
SELECT AVG(temperature_c) AS temperatura_media
FROM SENSORES;
```

Calcular a média de umidade do solo:

```sql
SELECT AVG(soil_moisture) AS media_umidade_solo
FROM SENSORES;
```

Agrupar por tipo de cultura:

```sql
SELECT crop_type, COUNT(*) AS quantidade
FROM SENSORES
GROUP BY crop_type;
```

Filtrar registros com chuva acima de 100 mm:

```sql
SELECT *
FROM SENSORES
WHERE rainfall_mm > 100;
```

## Prints do Oracle

Os prints reais foram colocados na pasta `prints/`.

Lista de evidências:

- `01_conexao_oracle.png`: conexão `FIAP` aberta no Oracle SQL Developer.
- `03_tabela_criada.png`: tabela `SENSORES` criada, com as colunas e tipos de dados.
- `04_select_funcionando.png`: consulta `SELECT * FROM SENSORES;` retornando 10 registros.
- `05_count_total.png`: consulta com `COUNT(*)`, mostrando o total de registros.
- `06_media_temperatura.png`: consulta com média da temperatura.
- `07_group_by_cultura.png`: consulta agrupando os registros por cultura.
- `08_filtro_chuva.png`: consulta filtrando chuva acima de 100 mm.

### Conexão com o Oracle

![Conexão com o Oracle](prints/01_conexao_oracle.png)

### Tabela criada no Oracle

![Tabela criada](prints/03_tabela_criada.png)

### SELECT funcionando

![SELECT funcionando](prints/04_select_funcionando.png)

### COUNT total

![COUNT total](prints/05_count_total.png)

### Média de temperatura

![Média de temperatura](prints/06_media_temperatura.png)

### Agrupamento por cultura

![Agrupamento por cultura](prints/07_group_by_cultura.png)

### Filtro de chuva

![Filtro de chuva](prints/08_filtro_chuva.png)

## Scripts SQL

Os scripts estão dentro da pasta `sql/`:

- `criar_tabela.sql`: cria a tabela `SENSORES`.
- `consultas.sql`: contém consultas usadas para validar e analisar os dados.
- `exemplos_select.sql`: contém consultas mais simples para testar no Oracle SQL Developer.

## Evidencias da entrega

Para esta versão, vou organizar a entrega usando os prints do Oracle SQL Developer como evidência principal.

Os prints mostram a conexão, a tabela criada, o `SELECT * FROM SENSORES;` funcionando e algumas consultas extras. A tela da importação não foi salva, mas a importação fica comprovada porque a tabela `SENSORES` aparece criada e o `SELECT` retorna os registros importados.

## Conclusão

Com este projeto, foi possível organizar os arquivos da entrega obrigatória da Fase 3 e deixar preparado o processo de importação dos dados para o Oracle.

Depois da importação, as consultas SQL ajudam a conferir se os dados entraram corretamente na tabela e também permitem fazer análises simples, como contagem de registros, médias e agrupamentos.

Com os prints na pasta `prints/`, o projeto fica pronto para subir no GitHub.
