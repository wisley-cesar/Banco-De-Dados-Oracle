
---

# 📊 Consultas SQL com Funções Agregadas

Este repositório contém exemplos de consultas SQL utilizando **funções agregadas** como `SUM`, `AVG`, `MAX`, `MIN`, além de `GROUP BY`, `HAVING` e `ORDER BY`. As consultas foram feitas com base em tabelas fictícias, com o objetivo de aprender e praticar conceitos fundamentais do SQL.

---

## 📁 Tabelas Utilizadas

* `TABELA_DE_CLIENTES`
* `TABELA_DE_PRODUTOS`
* `ITENS_NOTAS_FISCAIS`

---

## 📌 Consultas Realizadas

### ✅ Consulta 1

Seleciona todos os registros e colunas da tabela de clientes.

```sql
SELECT * FROM TABELA_DE_CLIENTES;
```

---

### ✅ Consulta 2

Soma o limite de crédito total por estado.

```sql
SELECT 
    ESTADO,
    SUM(LIMITE_DE_CREDITO) AS LIMITE_TOTAL
FROM TABELA_DE_CLIENTES
GROUP BY ESTADO;
```

---

### ✅ Consulta 3

Filtra os estados cuja soma do limite de crédito seja maior ou igual a R\$900.000.

```sql
SELECT 
    ESTADO,
    SUM(LIMITE_DE_CREDITO) AS LIMITE_TOTAL
FROM TABELA_DE_CLIENTES
GROUP BY ESTADO
HAVING SUM(LIMITE_DE_CREDITO) >= 900000;
```

---

### ✅ Consulta 4

Mostra o maior e o menor preço de lista para cada tipo de embalagem, considerando apenas produtos com preço maior ou igual a R\$10 e onde o maior preço seja pelo menos R\$15.

```sql
SELECT 
    EMBALAGEM,
    MAX(PRECO_DE_LISTA) AS MAIOR_PRECO,
    MIN(PRECO_DE_LISTA) AS MENOR_PRECO 
FROM TABELA_DE_PRODUTOS
WHERE PRECO_DE_LISTA >= 10
GROUP BY EMBALAGEM
HAVING MAX(PRECO_DE_LISTA) >= 15;
```

---

## 📌 Atividades

### 📝 Atividade 01

Consulta que retorna a quantidade total vendida por produto, ordenando do mais vendido para o menos vendido.

```sql
SELECT
    CODIGO_DO_PRODUTO,
    SUM(QUANTIDADE) AS QUANTIDADE_TOTAL
FROM ITENS_NOTAS_FISCAIS
GROUP BY CODIGO_DO_PRODUTO
ORDER BY QUANTIDADE_TOTAL DESC;
```

---

### 📝 Atividade 02

Mesma lógica da anterior, mas mostra somente os produtos com mais de 394.000 unidades vendidas.

```sql
SELECT
    CODIGO_DO_PRODUTO,
    SUM(QUANTIDADE) AS QUANTIDADE_TOTAL
FROM ITENS_NOTAS_FISCAIS
GROUP BY CODIGO_DO_PRODUTO
HAVING SUM(QUANTIDADE) > 394000
ORDER BY QUANTIDADE_TOTAL DESC;
```

---

## 🧠 Conceitos Utilizados

* **SELECT \***: Seleciona todas as colunas.
* **SUM()**: Soma os valores de uma coluna.
* **MAX() / MIN()**: Retorna o maior/menor valor.
* **GROUP BY**: Agrupa os dados por uma ou mais colunas.
* **HAVING**: Filtra os resultados *após* o agrupamento.
* **ORDER BY**: Ordena os resultados (ASC/DESC).

---

## 👨‍💻 Autor

**Wisley César Borges do Vale**
Estudante de Ciência da Computação
Instituto Federal Goiano — Campus Morrinhos
GitHub: [@wisley-cesar](https://github.com/wisley-cesar)

---

