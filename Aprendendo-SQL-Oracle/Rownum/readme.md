

---

### 📁 — **Uso do `ROWNUM` no Oracle SQL**

#### 📌 Objetivo

Nesta seção, aprendemos como utilizar o `ROWNUM` no Oracle SQL — um recurso útil para **limitar resultados** e **numerar linhas** em consultas.

---

## ✅ O que é o `ROWNUM`?

O `ROWNUM` é uma pseudo-coluna do Oracle que **atribui um número sequencial a cada linha** retornada por uma consulta.
Ele começa em **1** e vai aumentando **conforme as linhas são retornadas**.

---

### 🔍 1. Consultando todos os produtos da tabela

```sql
SELECT
    * 
FROM TABELA_DE_PRODUTOS;
```

> Isso retorna **todos os produtos** sem nenhuma ordenação ou limite.

---

### 🔢 2. Adicionando `ROWNUM` à consulta

```sql
SELECT ROWNUM,
       TP.*
FROM TABELA_DE_PRODUTOS TP;
```

> **💡 Pense da seguinte forma:**
> O Oracle cria uma **coluna temporária** chamada `ROWNUM` que numera as linhas retornadas pela consulta **de forma sequencial** a partir de 1.

| ROWNUM | ID\_PRODUTO | SABOR   |
| ------ | ----------- | ------- |
| 1      | 101         | Laranja |
| 2      | 102         | Limão   |
| ...    | ...         | ...     |

---

### 🎯 3. Pegando apenas os 5 primeiros produtos

```sql
SELECT ROWNUM, 
       TP.*
FROM TABELA_DE_PRODUTOS TP 
WHERE ROWNUM <= 5;
```

> Isso retorna apenas as **primeiras 5 linhas** da consulta, numeradas com o `ROWNUM`.

---

### ✅ 4. Não é obrigatório mostrar o `ROWNUM` no resultado

```sql
SELECT 
    TP.*
FROM TABELA_DE_PRODUTOS TP 
WHERE ROWNUM <= 5;
```

> **📘 Dica:** Você pode **usar `ROWNUM` no filtro** mesmo sem exibi-lo no resultado final.

---

## ⚠️ Cuidado com `ROWNUM` + `ORDER BY`

O `ROWNUM` é atribuído **antes** da ordenação.
Ou seja, a filtragem por `ROWNUM` acontece **antes do `ORDER BY`**. Isso pode causar confusões!

```sql
-- Isso NÃO retorna os 5 menores preços, por exemplo
SELECT *
FROM TABELA_DE_PRODUTOS
WHERE ROWNUM <= 5
ORDER BY PRECO;
```

✅ Para garantir os 5 **menores preços**, use uma subquery:

```sql
SELECT *
FROM (
  SELECT *
  FROM TABELA_DE_PRODUTOS
  ORDER BY PRECO
)
WHERE ROWNUM <= 5;
```

---

## 🧠 Resumo Rápido

| Comando                 | Explicação                                      |
| ----------------------- | ----------------------------------------------- |
| `ROWNUM`                | Numera as linhas da consulta de 1 em diante     |
| `ROWNUM <= N`           | Retorna as N primeiras linhas                   |
| `ROWNUM` com `ORDER BY` | Precisa de subquery para funcionar corretamente |

---

## 🧪 Teste você mesmo

* Tente aplicar `ROWNUM` para pegar os 10 primeiros produtos ordenados por nome.
* Teste `ROWNUM` com e sem `ORDER BY` para ver a diferença na prática.

---

