
---

### 📁  — **Usando a cláusula `WHERE` em SQL com Oracle**

#### 📌 Objetivo

Neste módulo, vamos entender como **filtrar registros** usando a cláusula `WHERE`, que é um dos recursos mais usados em consultas SQL.
Além disso, vamos aprender a diferença entre **comparações simples**, **uso de `LIKE`** e o comportamento **case-sensitive** no Oracle.

---

## ✅ O que é a cláusula `WHERE`?

A cláusula `WHERE` serve para **filtrar os dados** de uma tabela, retornando apenas os registros que atendem a **condições específicas**.

---

### 🔎 1. Sem filtro (`SELECT *`)

```sql
SELECT 
    *
FROM TABELA_DE_CLIENTES;
```

> **Resultado:** Retorna todos os registros da tabela.

---

### 🔍 2. Condição sempre verdadeira

```sql
SELECT *
FROM TABELA_DE_CLIENTES
WHERE 1 = 1;
```

> Mesmo resultado que a consulta anterior.
> `1 = 1` é uma condição **sempre verdadeira**, usada em alguns casos para facilitar a montagem dinâmica de queries.

---

### 🌆 3. Filtro por valor exato em uma coluna

```sql
SELECT *
FROM TABELA_DE_CLIENTES
WHERE CIDADE = 'Sao Paulo';
```

> Retorna apenas os registros onde a cidade é exatamente **"Sao Paulo"**.
> A comparação é **case-sensitive** no Oracle.

---

### 🔎 4. Filtro com `LIKE` (busca parcial)

```sql
SELECT *
FROM TABELA_DE_CLIENTES
WHERE CIDADE LIKE '%Sao%';
```

> Retorna registros onde a palavra **"Sao"** aparece **em qualquer parte do nome da cidade**.

---

### 🔠 5. Strings usam aspas simples

```sql
SELECT *
FROM TABELA_DE_PRODUTOS 
WHERE CODIGO_DO_PRODUTO = '290478';
```

> Comparações com **valores de texto** (como códigos, sabores, cidades) **usam aspas simples** `'valor'`.

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS
WHERE SABOR = 'Laranja';
```

---

### 📦 6. Diferença de maiúsculas e minúsculas (case-sensitive)

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS
WHERE EMBALAGEM = 'PET';
```

> Retorna resultados pois o valor é exatamente igual ao armazenado.

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS
WHERE EMBALAGEM = 'pet';
```

> Não retorna nada.
> Em Oracle, por padrão, **comparações são sensíveis a maiúsculas e minúsculas**.

---

## 🧠 Resumo Rápido

| Exemplo                              | Explicação                                    |
| ------------------------------------ | --------------------------------------------- |
| `WHERE COLUNA = 'Valor'`             | Filtro por igualdade exata                    |
| `WHERE COLUNA LIKE '%texto%'`        | Filtro por parte do texto                     |
| `WHERE COLUNA = 'Texto'` ≠ `'texto'` | Comparações diferenciam maiúsculas/minúsculas |
| Aspas simples `'valor'`              | Para valores literais (strings)               |
| Aspas duplas `"Alias"`               | Para apelidos de colunas                      |

---

## 🧪 Dica prática

Para **ignorar letras maiúsculas/minúsculas** e fazer a comparação sem se preocupar com o formato do dado:

```sql
SELECT *
FROM TABELA_DE_PRODUTOS
WHERE UPPER(EMBALAGEM) = 'PET';
```

> A função `UPPER()` transforma tudo para maiúsculas antes de comparar.

---
