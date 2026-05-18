# Pasta de dados

Nesta pasta fica o arquivo CSV usado na importacao para o Oracle SQL Developer.

Arquivo criado:

```text
SENSORES.csv
```

Ele tem dados simples de exemplo para conseguir criar a tabela e testar a importacao no Oracle.

Se voce ja tiver o CSV real da Fase 2, substitua o arquivo por ele, mantendo os nomes das colunas se possivel.

As colunas esperadas são:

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

Se o CSV tiver nomes de colunas diferentes, é preciso ajustar os scripts SQL ou alterar os nomes das colunas na importação.

Importante: o CSV usado de verdade na importacao deve ser o mesmo mostrado nos prints do Oracle SQL Developer.
