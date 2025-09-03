
---

### 📁 README.md — **Funções Agregadas e Fórmulas Matemáticas em SQL (Oracle)**

#### 📌 Objetivo

Aprender a utilizar **funções agregadas** em SQL para realizar cálculos e sumarizações de dados em consultas com `GROUP BY`, como soma, média, contagem, valores máximos e mínimos.

---

## 🧮 Principais funções agregadas

| Função    | Descrição                       |
| --------- | ------------------------------- |
| `SUM()`   | Soma os valores                 |
| `AVG()`   | Média dos valores               |
| `MAX()`   | Retorna o maior valor           |
| `MIN()`   | Retorna o menor valor           |
| `COUNT()` | Conta a quantidade de registros |

Essas funções **operam sobre um conjunto de linhas**, muitas vezes usando `GROUP BY` para agrupar os dados.

---

## 🔍 Exemplos práticos

### 1. Visualizando todos os registros

```sql
SELECT * FROM TABELA_DE_CLIENTES;
```

---

### 2. Combinando cidade e idade de forma única

```sql
SELECT DISTINCT 
    CIDADE,
    IDADE
FROM TABELA_DE_CLIENTES 
ORDER BY CIDADE, IDADE;
```

---

### 3. Soma das idades por cidade

```sql
SELECT 
    CIDADE,
    SUM(IDADE)
FROM TABELA_DE_CLIENTES 
GROUP BY CIDADE
ORDER BY CIDADE;
```

> 🔎 **Observação:** `DISTINCT` não é necessário com `GROUP BY`.

---

### 4. Soma dos volumes de compra e limites de crédito por cidade

```sql
SELECT  
    CIDADE,
    SUM(VOLUME_DE_COMPRA) AS VALOR_TOTAL_DE_COMPRA,
    SUM(LIMITE_DE_CREDITO) AS VALOR_TOTAL_DE_CREDITO
FROM TABELA_DE_CLIENTES 
GROUP BY CIDADE
ORDER BY CIDADE;
```

---

### 5. Soma do limite de crédito e das idades por cidade

```sql
SELECT 
    CIDADE, 
    SUM(LIMITE_DE_CREDITO),
    SUM(IDADE)
FROM TABELA_DE_CLIENTES 
GROUP BY CIDADE 
ORDER BY CIDADE;
```

---

### 6. Maior preço de lista por tipo de embalagem

```sql
SELECT 
    EMBALAGEM,
    MAX(PRECO_DE_LISTA)
FROM TABELA_DE_PRODUTOS
GROUP BY EMBALAGEM 
ORDER BY EMBALAGEM;
```

---

### 7. Listando os produtos e suas embalagens

```sql
SELECT 
    EMBALAGEM,
    NOME_DO_PRODUTO
FROM TABELA_DE_PRODUTOS
ORDER BY EMBALAGEM;
```

---

### 8. Contagem de produtos por embalagem

```sql
SELECT 
    EMBALAGEM,
    COUNT(*)
FROM TABELA_DE_PRODUTOS
GROUP BY EMBALAGEM
ORDER BY EMBALAGEM;
```

---

### 9. Contando produtos de sabor 'Laranja' por embalagem

```sql
SELECT 
    EMBALAGEM,
    COUNT(*) AS QTD_PRODUTO
FROM TABELA_DE_PRODUTOS 
WHERE SABOR = 'Laranja'
GROUP BY EMBALAGEM
ORDER BY EMBALAGEM;
```

---

### 10. Contando produtos 'Laranja' por embalagem e nome

```sql
SELECT 
    EMBALAGEM,
    NOME_DO_PRODUTO,
    COUNT(*) AS QTD_PRODUTO
FROM TABELA_DE_PRODUTOS 
WHERE SABOR = 'Laranja'
GROUP BY EMBALAGEM, NOME_DO_PRODUTO
ORDER BY EMBALAGEM;
```

> 📘 **Importante:** Quando usar `GROUP BY`, todas as colunas fora da função agregada devem estar no `GROUP BY`.

---

## 🧠 Dica rápida

* `GROUP BY` sempre deve acompanhar o uso de funções agregadas **quando for usada qualquer outra coluna na `SELECT`**.
* Sempre use **alias (`AS`)** para nomear colunas calculadas, isso torna o resultado mais compreensível.
* Funções agregadas **ignoram valores nulos**, exceto `COUNT(*)`, que conta tudo.

---

