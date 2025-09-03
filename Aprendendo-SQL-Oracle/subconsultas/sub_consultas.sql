-- Soma o preço de lista dos produtos agrupados por embalagem
SELECT 
    embalagem,                               -- Coluna que será usada para agrupar
    SUM(preco_de_lista) AS soma_preco        -- Soma dos preços de lista para cada embalagem
FROM tabela_de_produtos
GROUP BY embalagem;                          -- Agrupa os resultados por tipo de embalagem


-- Mesmo cálculo acima, mas filtrando apenas embalagens com soma >= 80
SELECT 
    embalagem, 
    SUM(preco_de_lista) AS soma_preco
FROM tabela_de_produtos
GROUP BY embalagem
HAVING SUM(preco_de_lista) >= 80;            -- HAVING filtra após o agrupamento (diferente do WHERE que filtra antes)


-- Usando subconsulta para calcular a soma por embalagem e depois filtrar no SELECT externo
SELECT 
    SOMA_EMBALAGENS.embalagem,               -- Nome da embalagem vindo da subconsulta
    SOMA_EMBALAGENS.soma_preco               -- Soma dos preços vinda da subconsulta
FROM (
    SELECT 
        embalagem, 
        SUM(preco_de_lista) AS soma_preco
    FROM tabela_de_produtos tp
    GROUP BY embalagem                       -- Agrupa por embalagem
) SOMA_EMBALAGENS 
WHERE SOMA_EMBALAGENS.soma_preco >= 80;      -- Filtra no SELECT externo os registros com soma >= 80


-- Lista código e nome do produto, com a soma da quantidade vendida, apenas para produtos com mais de 394.000 unidades
SELECT 
    INF.CODIGO_DO_PRODUTO,                   -- Código do produto (da tabela de itens)
    TP.NOME_DO_PRODUTO,                       -- Nome do produto (da tabela de produtos)
    SUM(INF.QUANTIDADE)                       -- Soma total da quantidade vendida
FROM ITENS_NOTAS_FISCAIS INF
INNER JOIN TABELA_DE_PRODUTOS TP              -- Junta itens e produtos
    ON INF.CODIGO_DO_PRODUTO = TP.CODIGO_DO_PRODUTO
GROUP BY INF.CODIGO_DO_PRODUTO, TP.NOME_DO_PRODUTO -- Agrupa por código e nome
HAVING SUM(INF.QUANTIDADE) > 394000           -- Filtra produtos com quantidade total > 394.000
ORDER BY SUM(INF.QUANTIDADE) DESC;            -- Ordena do maior para o menor


-- Mesmo cálculo acima, mas usando subconsulta para separar a lógica
SELECT 
     QTD_PRODUTO.CODIGO_DO_PRODUTO,           -- Código do produto vindo da subconsulta
     QTD_PRODUTO.NOME_DO_PRODUTO,             -- Nome do produto vindo da subconsulta
     QTD_PRODUTO.QUANTIDADE_TOTAL             -- Quantidade total vinda da subconsulta
FROM (
    SELECT 
        INF.CODIGO_DO_PRODUTO,
        TP.NOME_DO_PRODUTO, 
        SUM(INF.QUANTIDADE) AS QUANTIDADE_TOTAL -- Soma a quantidade total vendida
    FROM ITENS_NOTAS_FISCAIS INF
    INNER JOIN TABELA_DE_PRODUTOS TP 
        ON TP.CODIGO_DO_PRODUTO = INF.CODIGO_DO_PRODUTO
    GROUP BY INF.CODIGO_DO_PRODUTO, TP.NOME_DO_PRODUTO -- Agrupa por código e nome
) QTD_PRODUTO
WHERE QTD_PRODUTO.QUANTIDADE_TOTAL >= 394000  -- Filtra produtos com quantidade total >= 394.000
ORDER BY QTD_PRODUTO.QUANTIDADE_TOTAL DESC;   -- Ordena do maior para o menor
