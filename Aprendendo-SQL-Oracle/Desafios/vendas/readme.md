
# 📘 Consulta de Clientes e Vendas no Oracle SQL

Este repositório contém exemplos de consultas SQL para análise de clientes, notas fiscais e itens vendidos. O foco é demonstrar:

* Seleção simples de registros
* Consultas agregadas (`SUM`, `GROUP BY`)
* Subqueries
* Cálculos percentuais e classificação de resultados

---

## 📌 Índice

1. [Seleção de registros](#-seleção-de-registros)
2. [Consultas agregadas](#-consultas-agregadas)
3. [Subqueries para análise por cliente e mês](#-subqueries-para-análise-por-cliente-e-mês)
4. [Cálculos percentuais e classificação](#-cálculos-percentuais-e-classificação)

---

## 📝 Seleção de registros

Consultas simples para visualizar os dados das tabelas:

```sql
-- Todos os clientes
SELECT * FROM tabela_de_clientes;

-- Todas as notas fiscais
SELECT * FROM notas_fiscais;

-- Todos os itens das notas fiscais
SELECT * FROM ITENS_NOTAS_FISCAIS;  
```

✅ Importante: essas consultas são úteis para inspecionar os dados antes de realizar análises mais complexas.

---

## 📊 Consultas agregadas

Exemplo de **soma de quantidade de produtos vendidos**, agrupada por CPF do cliente e mês/ano da venda:

```sql
SELECT 
    nf.CPF,                                      -- CPF do cliente
    to_char(nf.data_venda,'MM-YYYY') as mes_ano, -- Mês/ano da venda
    sum(inf.quantidade) as quantidade_total      -- Soma das quantidades vendidas
FROM  notas_fiscais nf 
INNER JOIN itens_notas_fiscais inf
    ON inf.numero = nf.numero
GROUP BY nf.CPF, to_char(nf.data_venda,'MM-YYYY');
```

🔹 Aqui:

* `INNER JOIN` relaciona cada nota fiscal com seus itens
* `GROUP BY` permite agregar dados por cliente e mês/ano
* `SUM` calcula o total de produtos vendidos

---

## 🔍 Subqueries para análise por cliente e mês

Exemplo de **junção de clientes com vendas totais por mês** usando subquery:

```sql
SELECT
    tc.nome,              
    tc.cpf,               
    tv.mes_ano,          
    tc.volume_de_compra, 
    tv.quantidade_total  
FROM tabela_de_clientes tc 
INNER JOIN (
    SELECT 
        nf.CPF, 
        to_char(nf.data_venda,'MM-YYYY') as mes_ano, 
        sum(inf.quantidade) as quantidade_total
    FROM notas_fiscais nf 
    INNER JOIN itens_notas_fiscais inf 
        ON inf.numero = nf.numero
    GROUP BY nf.CPF, to_char(nf.data_venda,'MM-YYYY')
) tv 
    ON tv.cpf = tc.cpf;
```

🔹 Aqui:

* A **subquery** calcula o total vendido por cliente e mês
* A consulta externa une esses dados com a tabela de clientes
* Permite análises mais detalhadas sem alterar a tabela original

---

## 📈 Cálculos percentuais e classificação

Consulta final que calcula a diferença percentual entre **volume de compra do cliente** e **quantidade total vendida**, classificando como **válida** ou **inválida**:

```sql
SELECT
    tc.nome,                               
    tc.cpf,                                
    tv.mes_ano,                            
    tc.volume_de_compra,                   
    tv.quantidade_total,                   
    to_char((1 - (volume_de_compra / quantidade_total)) * 100, '00.99') || ' %' as valor_percentual,
    (CASE 
        WHEN tc.volume_de_compra >= tv.quantidade_total THEN 'VENDAS VÁLIDAS'
        ELSE 'VENDAS INVÁLIDAS' 
     END) as Resultado
FROM tabela_de_clientes tc 
INNER JOIN (
    SELECT 
        nf.CPF, 
        to_char(nf.data_venda,'MM-YYYY') as mes_ano, 
        sum(inf.quantidade) as quantidade_total
    FROM notas_fiscais nf 
    INNER JOIN itens_notas_fiscais inf 
        ON inf.numero = nf.numero
    GROUP BY nf.CPF, to_char(nf.data_venda,'MM-YYYY')
) tv 
    ON tv.cpf = tc.cpf
WHERE (volume_de_compra - quantidade_total) < 0;
```

🔹 Pontos importantes:

* O **`CASE`** classifica vendas como válidas ou inválidas
* O **`to_char(..., '00.99') || '%'`** formata o resultado percentual
* O filtro `WHERE (volume_de_compra - quantidade_total) < 0` mostra apenas clientes com volume menor que o vendido

---

## 🚀 Conclusão

Esse conjunto de consultas SQL permite:

* Visualizar dados completos das tabelas
* Calcular totais e agregados por cliente e período
* Criar análises com subqueries
* Aplicar cálculos percentuais e classificações para auditoria de vendas

✅ Ideal para análises de **controle de vendas, relatórios e dashboards**.

