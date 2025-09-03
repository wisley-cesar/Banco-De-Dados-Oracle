
# 📅 Funções de Data no Oracle SQL

Este guia apresenta as principais **funções de data no Oracle SQL**, mostrando como obter, formatar e manipular datas de forma prática.

---

## 🔹 1. A Tabela Especial `DUAL`

No Oracle, a tabela `DUAL` é usada para **executar funções ou expressões sem precisar acessar uma tabela real**.

```sql
-- Retorna a data e hora atuais do sistema
SELECT SYSDATE FROM dual;
````

---

## 🔹 2. Formatando Datas

A função `TO_CHAR` converte **datas ou números** em texto (string), permitindo aplicar **formatos personalizados**.

### Principais formatos:

* `dd` → dia (01–31)
* `mm` → mês numérico (01–12)
* `yyyy` → ano com 4 dígitos (2025)
* `yy` → ano com 2 dígitos (25)
* `hh24` → hora em formato 24h
* `hh12` → hora em formato 12h
* `mi` → minutos
* `ss` → segundos

### Exemplos:

```sql
SELECT TO_CHAR(SYSDATE, 'dd/mm/yy hh:mi:ss')     AS data_formatada FROM dual;
SELECT TO_CHAR(SYSDATE, 'dd/mm/yyyy hh12:mi:ss') AS data_formatada FROM dual;
SELECT TO_CHAR(SYSDATE, 'dd/mm/yyyy hh24:mi:ss') AS data_formatada FROM dual;
```

---

## 🔹 3. Formatando Datas de Colunas

```sql
SELECT nome, data_de_nascimento
FROM tabela_de_clientes;
```

Com formatação e idioma:

```sql
SELECT 
    nome,
    TO_CHAR(
        data_de_nascimento, 
        'dd month yyyy, day', 
        'NLS_DATE_LANGUAGE=PORTUGUESE'
    ) AS data_de_nascimento
FROM tabela_de_clientes;
```

### Outros formatos úteis:

* `month` → nome completo do mês (ex: Janeiro)
* `mon` → mês abreviado (ex: Jan)
* `day` → dia da semana (ex: Segunda-feira)
* `dy` → dia da semana abreviado (ex: Seg)

---

## 🔹 4. Operações com Datas

### Somando/Subtraindo dias:

```sql
-- Data atual + 114 dias
SELECT SYSDATE + 114 AS data_futura FROM dual;
```

### Cálculo de idade (aproximado):

```sql
SELECT 
    nome,
    (SYSDATE - data_de_nascimento) / 365 AS idade_aproximada
FROM tabela_de_clientes;
```

---

## 🔹 5. Cálculo de Idade Preciso

A função `MONTHS_BETWEEN` retorna o número de meses entre duas datas.

```sql
SELECT 
    nome,
    data_de_nascimento,
    MONTHS_BETWEEN(SYSDATE, data_de_nascimento) / 12 AS idade_calculada
FROM tabela_de_clientes;
```

---

## 🔹 6. Manipulando Datas

### `ADD_MONTHS` → Soma ou subtrai meses:

```sql
-- Data atual + 4 meses
SELECT ADD_MONTHS(SYSDATE, 4) AS data_mais_quatro_meses 
FROM dual;
```

### `NEXT_DAY` → Próxima ocorrência de um dia da semana:

```sql
-- Próxima sexta-feira (5 = sexta)
SELECT NEXT_DAY(SYSDATE, 5) AS proxima_sexta
FROM dual;
```

### `LAST_DAY` → Último dia do mês:

```sql
SELECT LAST_DAY(SYSDATE) AS ultimo_dia_do_mes
FROM dual;
```

---

## 🔹 7. Ajustando Datas com `TRUNC` e `ROUND`

* `TRUNC` → corta a data (ex: primeiro dia do ano ou mês).
* `ROUND` → arredonda para cima ou para baixo.

```sql
-- Primeiro dia do ano
SELECT TRUNC(SYSDATE, 'year') AS primeiro_dia_do_ano
FROM dual;

-- Arredondando a data para o ano mais próximo
SELECT ROUND(SYSDATE, 'year') AS primeiro_dia_do_ano_arredondado
FROM dual;
```

---

## ✅ Resumo Rápido

| Função           | O que faz                                      |
| ---------------- | ---------------------------------------------- |
| `SYSDATE`        | Data e hora atuais do sistema                  |
| `TO_CHAR`        | Formata datas em string                        |
| `MONTHS_BETWEEN` | Diferença em meses entre duas datas            |
| `ADD_MONTHS`     | Soma ou subtrai meses                          |
| `NEXT_DAY`       | Próxima ocorrência de um dia da semana         |
| `LAST_DAY`       | Último dia do mês                              |
| `TRUNC`          | "Corta" a data (ex: primeiro dia do ano/mês)   |
| `ROUND`          | Arredonda a data (ex: para o ano mais próximo) |

---

📌 **Dicas Importantes:**

* Sempre use **NLS\_DATE\_LANGUAGE** quando quiser formatar datas em outro idioma.
* Diferenças de dias podem ser obtidas com `SYSDATE - outra_data`.
* Para idades, prefira `MONTHS_BETWEEN` para maior precisão.

```

