
---

### 📁  — **Ordenação com `ORDER BY` no Oracle SQL**

#### 📌 Objetivo

Neste material, vamos aprender como usar o comando `ORDER BY` para **ordenar os resultados de uma consulta** SQL de forma crescente ou decrescente, com um ou mais critérios.

---

## ✅ O que é o `ORDER BY`?

A cláusula `ORDER BY` organiza os resultados retornados pela consulta **em ordem crescente (ASC)** ou **decrescente (DESC)** com base em uma ou mais colunas.

---

## 🧭 Exemplos práticos

---

### 🗓️ 1. Ordenando por data de nascimento (mais antigo → mais novo)

```sql
SELECT * 
FROM TABELA_DE_CLIENTES 
ORDER BY DATA_DE_NASCIMENTO ASC;
```

> **`ASC` (crescente)** é o padrão.
> Pode ser omitido, como no exemplo abaixo:

```sql
SELECT * 
FROM TABELA_DE_CLIENTES 
ORDER BY DATA_DE_NASCIMENTO;
```

---

### 🗓️ 2. Ordenando por data de nascimento do mais novo para o mais velho

```sql
SELECT * 
FROM TABELA_DE_CLIENTES 
ORDER BY DATA_DE_NASCIMENTO DESC;
```

---

### 🔠 3. Ordenando nomes de trás pra frente (Z → A)

```sql
SELECT * 
FROM TABELA_DE_CLIENTES 
ORDER BY NOME DESC;
```

---

### 💵 4. Ordenando produtos pelo preço (do menor para o maior)

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS 
ORDER BY PRECO_DE_LISTA;
```

### 💵 5. Ordenando produtos do mais caro para o mais barato

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS 
ORDER BY PRECO_DE_LISTA DESC;
```

---

### 📦 6. Ordenando por **múltiplos critérios**

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS 
ORDER BY EMBALAGEM, NOME_DO_PRODUTO;
```

> Ordena primeiro por `EMBALAGEM` (A-Z), e depois por `NOME_DO_PRODUTO` dentro de cada tipo de embalagem.

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS 
ORDER BY EMBALAGEM DESC, NOME_DO_PRODUTO;
```

> Agora `EMBALAGEM` é ordenada de Z → A, e o nome continua A → Z.

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS 
ORDER BY EMBALAGEM, NOME_DO_PRODUTO DESC;
```

> Embalagem em ordem crescente, mas nomes em ordem decrescente dentro de cada embalagem.

---

### 🧪 7. Combinando `ORDER BY` com `WHERE`

```sql
SELECT * 
FROM TABELA_DE_PRODUTOS 
WHERE NOME_DO_PRODUTO LIKE '%Linha Refrescante% %Morango/Limao%'
  AND TAMANHO = '1 Litro'
ORDER BY PRECO_DE_LISTA DESC;
```

> Filtra produtos específicos e ordena do preço mais alto para o mais baixo.

---

### 📊 8. Ordenando itens por quantidade vendida

```sql
SELECT * 
FROM ITENS_NOTAS_FISCAIS 
WHERE CODIGO_DO_PRODUTO = '1101035'
ORDER BY QUANTIDADE DESC;
```

> Mostra primeiro as vendas com maiores quantidades do produto.

---

## 🧠 Resumo Rápido

| Cláusula SQL               | O que faz                                  |
| -------------------------- | ------------------------------------------ |
| `ORDER BY COLUNA`          | Ordena de forma crescente (padrão)         |
| `ORDER BY COLUNA ASC`      | Ordena de forma crescente (explicitamente) |
| `ORDER BY COLUNA DESC`     | Ordena de forma decrescente                |
| `ORDER BY COL1, COL2`      | Ordena por COL1, e desempata com COL2      |
| Pode ser usado com `WHERE` | Sim, funciona normalmente com filtros      |

---

## 💡 Dica extra

* Para ordenar por **colunas numéricas, texto ou data**, o `ORDER BY` se adapta automaticamente ao tipo de dado.
* Você pode usar **índices numéricos** no `ORDER BY` (não recomendado em produção):

```sql
SELECT NOME, DATA_DE_NASCIMENTO 
FROM TABELA_DE_CLIENTES 
ORDER BY 2 DESC; -- Ordena pela segunda coluna
```

---

