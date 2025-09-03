

# 📊 Agrupamentos, Filtros com `HAVING` e Subconsultas no SQL

Este script demonstra como realizar **agrupamentos** (`GROUP BY`), calcular **somatórios** (`SUM`) e filtrar resultados usando tanto **`HAVING`** quanto **subconsultas**.

---

## 🔹 1. Agrupando e somando valores
```sql
SELECT 
    embalagem,                               -- Agrupamento por tipo de embalagem
    SUM(preco_de_lista) AS soma_preco        -- Soma do preço de lista de cada embalagem
FROM tabela_de_produtos
GROUP BY embalagem;
````

* `GROUP BY` agrupa os registros com base no valor da coluna `embalagem`.
* `SUM(preco_de_lista)` calcula o total de preços para cada grupo.
* Nesta consulta, **nenhum filtro** foi aplicado.

---

## 🔹 2. Filtrando grupos com `HAVING`

```sql
SELECT 
    embalagem, 
    SUM(preco_de_lista) AS soma_preco
FROM tabela_de_produtos
GROUP BY embalagem
HAVING SUM(preco_de_lista) >= 80;
```

* **`HAVING`** filtra **após** o agrupamento.
* Diferente do `WHERE` (que filtra linhas antes do agrupamento), o `HAVING` filtra grupos já calculados.
* Aqui, apenas embalagens cuja soma dos preços seja **maior ou igual a 80** serão exibidas.

---

## 🔹 3. Fazendo o mesmo filtro com subconsulta

```sql
SELECT 
    SOMA_EMBALAGENS.embalagem,
    SOMA_EMBALAGENS.soma_preco
FROM (
    SELECT 
        embalagem, 
        SUM(preco_de_lista) AS soma_preco
    FROM tabela_de_produtos
    GROUP BY embalagem
) SOMA_EMBALAGENS
WHERE SOMA_EMBALAGENS.soma_preco >= 80;
```

* A subconsulta (`SOMA_EMBALAGENS`) calcula a soma por embalagem.
* O `WHERE` externo filtra somente embalagens com soma maior ou igual a 80.
* Funciona como o `HAVING`, mas com **mais flexibilidade** para reutilizar o resultado calculado.

---

## 🔹 4. Agrupamento com `HAVING` em tabelas relacionadas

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

* Une produtos e vendas (`INNER JOIN`).
* Agrupa por código e nome de produto.
* `HAVING` filtra **após o agrupamento** para pegar apenas produtos com **mais de 394.000 unidades vendidas**.

---

## 🔹 5. Mesmo cálculo, mas com subconsulta

```sql
SELECT 
     QTD_PRODUTO.CODIGO_DO_PRODUTO,
     QTD_PRODUTO.NOME_DO_PRODUTO,
     QTD_PRODUTO.QUANTIDADE_TOTAL
FROM (
    SELECT 
        INF.CODIGO_DO_PRODUTO,
        TP.NOME_DO_PRODUTO, 
        SUM(INF.QUANTIDADE) AS QUANTIDADE_TOTAL
    FROM ITENS_NOTAS_FISCAIS INF
    INNER JOIN TABELA_DE_PRODUTOS TP 
        ON TP.CODIGO_DO_PRODUTO = INF.CODIGO_DO_PRODUTO
    GROUP BY INF.CODIGO_DO_PRODUTO, TP.NOME_DO_PRODUTO
) QTD_PRODUTO
WHERE QTD_PRODUTO.QUANTIDADE_TOTAL >= 394000
ORDER BY QTD_PRODUTO.QUANTIDADE_TOTAL DESC;
```

* A subconsulta `QTD_PRODUTO` calcula o total de unidades por produto.
* O `WHERE` externo filtra os produtos com quantidade total >= 394.000.
* Ideal quando o resultado agrupado precisa ser reutilizado em **outras operações**.

---

## 📌 Diferença entre `HAVING` e Subconsulta

| Característica    | `HAVING`                                                     | Subconsulta                                                   |
| ----------------- | ------------------------------------------------------------ | ------------------------------------------------------------- |
| **Quando filtra** | Após o agrupamento                                           | Após a execução da subconsulta                                |
| **Onde é usado**  | Na mesma consulta com `GROUP BY`                             | Em uma consulta externa                                       |
| **Legibilidade**  | Mais curto e direto                                          | Mais flexível para reutilizar resultados                      |
| **Limitação**     | Só pode filtrar colunas agregadas no mesmo nível da consulta | Pode filtrar, ordenar, paginar e até fazer novos agrupamentos |
| **Exemplo ideal** | "Quero agrupar e filtrar direto"                             | "Quero guardar o resultado agrupado e depois trabalhar nele"  |

💡 **Resumo:**

* Use **`HAVING`** quando for apenas aplicar um filtro sobre agregações simples no mesmo momento do `GROUP BY`.
* Use **subconsulta** quando precisar:

  * Reutilizar o resultado agrupado.
  * Fazer filtros mais complexos.
  * Evitar repetição de cálculos.
  * Encadear mais operações sobre os dados agrupados.

---

## 🧠 Dica extra

Se o banco de dados for muito grande, **subconsultas** podem ter melhor desempenho, pois permitem criar filtros intermediários e trabalhar com conjuntos menores antes da consulta final.

```

