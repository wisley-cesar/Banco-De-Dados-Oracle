
````markdown
# 📊 Agrupamentos, Filtros e Criação de Views no SQL

Este script demonstra como:
- Agrupar dados e calcular somatórios (`GROUP BY` e `SUM`).
- Filtrar resultados agrupados (`HAVING` e `WHERE`).
- Criar e consultar **Views** para simplificar consultas.
- Combinar tabelas e Views com **JOIN**.

---

## 🔹 1. Subconsulta para soma de preços por embalagem

```sql
SELECT 
    SOMA_EMBALAGENS.embalagem,
    SOMA_EMBALAGENS.soma_preco
FROM (
    SELECT 
        embalagem, 
        SUM(preco_de_lista) AS soma_preco
    FROM tabela_de_produtos tp
    GROUP BY embalagem
) SOMA_EMBALAGENS 
WHERE SOMA_EMBALAGENS.soma_preco >= 80;
````

* A **subconsulta** calcula a soma do `preco_de_lista` agrupado por `embalagem`.
* O `WHERE` externo filtra apenas embalagens com soma maior ou igual a **80**.
* Vantagem: podemos reutilizar o resultado calculado em outros filtros ou joins.

---

## 🔹 2. Criando uma View para soma por embalagem

```sql
CREATE VIEW VW_SOMA_EMBALAGENS AS
SELECT 
    embalagem, 
    SUM(preco_de_lista) AS soma_preco
FROM tabela_de_produtos tp
GROUP BY embalagem;
```

* **View**: uma consulta salva no banco, como se fosse uma tabela virtual.
* Armazena o agrupamento e soma dos preços por `embalagem`.

---

## 🔹 3. Consultando a View com filtro

```sql
SELECT 
    EMBALAGEM, 
    SOMA_PRECO 
FROM VW_SOMA_EMBALAGENS 
WHERE SOMA_PRECO >= 80;
```

* Aqui, usamos a View para filtrar embalagens com soma de preços **>= 80**.
* O código fica mais limpo, pois a lógica de agrupamento já está pronta na View.

---

## 🔹 4. Fazendo JOIN entre tabela e View

```sql
SELECT 
    *
FROM TABELA_DE_PRODUTOS TP 
INNER JOIN VW_SOMA_EMBALAGENS VWSE 
    ON TP.EMBALAGEM = VWSE.EMBALAGEM
WHERE VWSE.soma_preco >= 80;
```

* **JOIN** combina os detalhes dos produtos (`TABELA_DE_PRODUTOS`) com as somas por embalagem (`VW_SOMA_EMBALAGENS`).
* Útil para visualizar dados detalhados somente das embalagens que atingiram o critério.

---

## 🔹 5. Soma da quantidade vendida por produto com HAVING

```sql
SELECT 
    INF.CODIGO_DO_PRODUTO,
    TP.NOME_DO_PRODUTO,
    SUM(INF.QUANTIDADE)
FROM ITENS_NOTAS_FISCAIS INF
INNER JOIN TABELA_DE_PRODUTOS TP 
    ON INF.CODIGO_DO_PRODUTO = TP.CODIGO_DO_PRODUTO
GROUP BY INF.CODIGO_DO_PRODUTO, TP.NOME_DO_PRODUTO
HAVING SUM(INF.QUANTIDADE) > 394000
ORDER BY SUM(INF.QUANTIDADE) DESC;
```

* `HAVING` filtra após o agrupamento.
* Apenas produtos com mais de **394.000 unidades vendidas** são exibidos.

---

## 🔹 6. Criando uma View para quantidade vendida por produto

```sql
CREATE VIEW VW_QTD_TOTAL_PRODUTO_VENDIDA AS
SELECT 
    INF.CODIGO_DO_PRODUTO,
    TP.NOME_DO_PRODUTO,
    SUM(INF.QUANTIDADE) AS QTD_TOTAL
FROM ITENS_NOTAS_FISCAIS INF 
INNER JOIN TABELA_DE_PRODUTOS TP 
    ON INF.CODIGO_DO_PRODUTO = TP.CODIGO_DO_PRODUTO
GROUP BY INF.CODIGO_DO_PRODUTO, TP.NOME_DO_PRODUTO;
```

* Esta View guarda a quantidade total vendida de cada produto.
* Facilita consultas futuras sem repetir toda a lógica.

---

## 🔹 7. Consultando a View de quantidade vendida

```sql
SELECT 
    *
FROM VW_QTD_TOTAL_PRODUTO_VENDIDA 
WHERE QTD_TOTAL >= 394000
ORDER BY QTD_TOTAL DESC;
```

* Apenas produtos com quantidade vendida **>= 394.000** são listados.
* Ordenados do maior para o menor.

---

## 📌 Vantagens de usar Views

* **Organização:** Código mais limpo e fácil de entender.
* **Reutilização:** A mesma lógica pode ser usada em várias consultas.
* **Manutenção:** Se precisar alterar o cálculo, basta mudar na View.

---

## 🧠 Dica extra: `HAVING` vs Subconsulta

| Característica | HAVING                         | Subconsulta                                           |
| -------------- | ------------------------------ | ----------------------------------------------------- |
| Quando filtra  | Após o `GROUP BY`              | Após a execução da consulta interna                   |
| Escopo         | Na mesma consulta              | Em uma consulta externa                               |
| Ideal para     | Filtros simples após agregação | Reaproveitar resultados agregados em outros contextos |
| Exemplo        | `HAVING SUM(vendas) > 1000`    | `(SELECT SUM(vendas) ... )`                           |

💡 **Resumo:** Use **HAVING** para filtros rápidos sobre agregações. Use **subconsultas** ou **Views** quando precisar reaproveitar resultados ou criar consultas mais complexas.

---

```

