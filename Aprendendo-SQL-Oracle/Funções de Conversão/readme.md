
---

# 📘 Funções e Exemplos em Oracle SQL

Este repositório contém exemplos práticos de **funções e comandos SQL no Oracle**, demonstrando manipulação de datas, números, strings e tratamento de valores nulos.

---

## 📌 Índice

1. [Extraindo partes de datas (`EXTRACT` + `TO_DATE`)](#-extraindo-partes-de-datas-extract--to_date)
2. [Conversão de valores (`TO_NUMBER` e `TO_CHAR`)](#-conversão-de-valores-to_number-e-to_char)
3. [Tratamento de valores nulos (`NVL`)](#-tratamento-de-valores-nulos-nvl)
4. [Junção de tabelas com `NVL` e `FULL JOIN`](#-junção-de-tabelas-com-nvl-e-full-join)

---

## 🗓 Extraindo partes de datas (`EXTRACT` + `TO_DATE`)

O **`EXTRACT`** é usado para extrair partes específicas de uma data (mês, ano, dia).
O **`TO_DATE`** converte uma string para o tipo `DATE`, conforme o formato informado.

```sql
-- Interpreta a data como dia/mês/ano
SELECT EXTRACT(month from to_date('12/11/2025', 'dd/mm/yyyy')) as mes
FROM dual;
-- Resultado: 11 (novembro)

-- Interpreta a data como mês/dia/ano
SELECT EXTRACT(month from to_date('12/11/2025', 'mm/dd/yyyy')) as mes
FROM dual;
-- Resultado: 12 (dezembro)
```

✅ Importante: Sempre ajustar o formato (`dd/mm/yyyy` ou `mm/dd/yyyy`) para evitar interpretações erradas.

---

## 🔢 Conversão de valores (`TO_NUMBER` e `TO_CHAR`)

### `TO_NUMBER`

Converte uma string numérica em número.

```sql
-- ERRADO: soma string diretamente
SELECT TO_NUMBER('10' + 10) FROM dual;

-- CERTO:
SELECT TO_NUMBER('10') + 10 FROM dual;
-- Resultado: 20
```

---

### `TO_CHAR`

Converte valores numéricos ou datas em string formatada.

```sql
-- Tenta converter para 4 dígitos apenas → ERRO
SELECT TO_CHAR('123.123', '9999') FROM dual;

-- Permite até 4 antes e 4 depois da vírgula
SELECT TO_CHAR('123.123', '9999.9999') FROM dual;
-- Resultado:  0123.1230

-- Formata com separador de milhar
SELECT TO_CHAR('123.123', '999,999') FROM dual;
-- Resultado:    123
```

---

## ⚡ Tratamento de valores nulos (`NVL`)

O **`NVL`** substitui valores nulos por um valor padrão.

```sql
SELECT NVL(10,0) FROM dual;   -- Resultado: 10
SELECT NVL(NULL,0) FROM dual; -- Resultado: 0
```

---

## 🔗 Junção de tabelas com `NVL` e `FULL JOIN`

O exemplo abaixo mostra como o `NVL` pode ser útil ao lidar com junções (`JOIN`), substituindo valores nulos por mensagens mais claras.

```sql
SELECT 
    NVL(tv.nome, 'Não Encontrado') AS nome_vendedor,
    NVL(tv.bairro, 'Não Encontrado') AS nome_bairro_vendedor,
    NVL(tc.nome, 'Não Encontrado') AS nome_cliente,
    NVL(tc.bairro, 'Não Encontrado') AS nome_bairro_cliente
FROM 
    tabela_de_vendedores tv
FULL JOIN 
    tabela_de_clientes tc
ON tc.bairro = tv.bairro;
```

👉 Aqui:

* O `FULL JOIN` garante que tanto vendedores quanto clientes sejam listados, mesmo sem correspondência.
* O `NVL` evita exibir `NULL`, substituindo por **"Não Encontrado"**.

---

## 🚀 Conclusão

Esse material exemplifica como:

* Trabalhar com **datas** corretamente.
* Converter **strings ↔ números** de forma segura.
* Tratar **valores nulos** em consultas.
* Melhorar **legibilidade em JOINs** usando `NVL`.

📖 Assim, você consegue escrever consultas mais robustas e confiáveis em Oracle SQL.

---

