
````markdown
# 🧠 INNER JOIN no Oracle SQL

## 📘 Conceito

O `INNER JOIN` é utilizado para **combinar registros de duas ou mais tabelas** com base em uma **condição de correspondência** entre colunas relacionadas.

Pense da seguinte forma...

> Imagine duas tabelas: uma com vendedores e outra com notas fiscais. Ambas têm uma coluna que representa o código do vendedor (por exemplo, `MATRICULA`). Se quisermos saber **quem vendeu o quê**, precisamos **ligar essas duas tabelas** por esse campo em comum. É aí que entra o `INNER JOIN`.

---

## 🛠️ Estrutura

```sql
SELECT ...
FROM TABELA_1
INNER JOIN TABELA_2 ON TABELA_1.COLUNA = TABELA_2.COLUNA
````

* TABELA\_1 e TABELA\_2: tabelas que serão relacionadas
* ON: condição de junção (colunas que se relacionam)
* Só serão retornados os registros **que existem nas duas tabelas** e que cumprem a condição

---

## 📋 Exemplos Práticos

### 🔍 Listar todos os vendedores e quantas notas fiscais eles emitiram

```sql
SELECT 
    TABELA_DE_VENDEDORES.NOME,
    NOTAS_FISCAIS.MATRICULA,
    COUNT(*) AS NUMERO_NOTAS_FISCAIS
FROM TABELA_DE_VENDEDORES 
INNER JOIN NOTAS_FISCAIS 
    ON TABELA_DE_VENDEDORES.MATRICULA = NOTAS_FISCAIS.MATRICULA
GROUP BY 
    TABELA_DE_VENDEDORES.NOME, 
    NOTAS_FISCAIS.MATRICULA;
```

### 💡 Explicação:

* Estamos **ligando a tabela de vendedores com a de notas fiscais** através da `MATRICULA`
* Assim, conseguimos saber **quantas notas cada vendedor emitiu**

---

### 📊 Ver todas as compras feitas por cada cliente e quem foi o vendedor

```sql
SELECT 
    TC.NOME AS NOME_CLIENTE,
    TC.CPF AS CPF_CLIENTE, 
    COUNT(*) AS NUMERO_DE_COMPRAS,
    SUM(INF.QUANTIDADE) AS QUANTIDADE_TOTAL,
    SUM(INF.PRECO) AS PRECO_TOTAL,
    TV.NOME AS NOME_VENDEDOR
FROM TABELA_DE_CLIENTES TC
INNER JOIN NOTAS_FISCAIS NF ON NF.CPF = TC.CPF 
INNER JOIN TABELA_DE_VENDEDORES TV ON TV.MATRICULA = NF.MATRICULA
INNER JOIN ITENS_NOTAS_FISCAIS INF ON INF.NUMERO = NF.NUMERO
GROUP BY 
    TC.NOME, 
    TC.CPF, 
    TV.NOME;
```

### 💡 Explicação:

* Ligamos 4 tabelas:

  * Clientes (`TC`)
  * Notas fiscais (`NF`)
  * Vendedores (`TV`)
  * Itens das notas fiscais (`INF`)
* Objetivo: **saber o total de compras que um cliente fez, o total de produtos comprados, o total pago e quem vendeu**

---

## 📌 Resumo

* `INNER JOIN` retorna apenas os registros **que existem em todas as tabelas envolvidas**
* É essencial quando queremos **relacionar informações espalhadas em diferentes tabelas**
* Muito usado em bancos relacionais para fazer relatórios, dashboards e análises

---

## 👨‍💻 Autor

**Wisley César Borges do Vale**
Estudante de Ciências da Computação
Instituto Federal Goiano — Campus Morrinhos

---
