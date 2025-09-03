-- Seleciona embalagem e soma de preços a partir de uma subconsulta
SELECT 
    SOMA_EMBALAGENS.embalagem,               -- Nome da embalagem vindo da subconsulta
    SOMA_EMBALAGENS.soma_preco               -- Soma dos preços vinda da subconsulta
FROM (
    SELECT 
        embalagem, 
        SUM(preco_de_lista) AS soma_preco    -- Soma o preço de lista por embalagem
    FROM tabela_de_produtos tp
    GROUP BY embalagem                       -- Agrupa por tipo de embalagem
) SOMA_EMBALAGENS 
WHERE SOMA_EMBALAGENS.soma_preco >= 80;      -- Filtra apenas embalagens com soma >= 80


-- Cria uma VIEW chamada VW_SOMA_EMBALAGENS para armazenar o resultado da soma por embalagem
CREATE VIEW VW_SOMA_EMBALAGENS AS
SELECT 
    embalagem, 
    SUM(preco_de_lista) AS soma_preco        -- Soma dos preços de lista por embalagem
FROM tabela_de_produtos tp
GROUP BY embalagem;                          -- Agrupamento por embalagem


-- Consulta a VIEW criada, filtrando embalagens com soma >= 80
SELECT 
    EMBALAGEM, 
    SOMA_PRECO 
FROM VW_SOMA_EMBALAGENS 
WHERE SOMA_PRECO >= 80;                      -- Filtro pós-agrupamento


-- Faz um JOIN entre a tabela de produtos e a VIEW para obter detalhes de produtos
SELECT 
    *                                        -- Traz todas as colunas das duas tabelas
FROM TABELA_DE_PRODUTOS TP 
INNER JOIN VW_SOMA_EMBALAGENS VWSE 
    ON TP.EMBALAGEM = VWSE.EMBALAGEM         -- Relaciona pelo campo embalagem
WHERE VWSE.soma_preco >= 80;                 -- Filtra embalagens com soma >= 80


-- Lista código e nome do produto, com a soma da quantidade vendida, apenas para produtos com mais de 394.000 unidades vendidas
SELECT 
    INF.CODIGO_DO_PRODUTO,                   -- Código do produto
    TP.NOME_DO_PRODUTO,                      -- Nome do produto
    SUM(INF.QUANTIDADE)                      -- Soma total de unidades vendidas
FROM ITENS_NOTAS_FISCAIS INF
INNER JOIN TABELA_DE_PRODUTOS TP 
    ON INF.CODIGO_DO_PRODUTO = TP.CODIGO_DO_PRODUTO -- Relaciona produto com item de nota fiscal
GROUP BY INF.CODIGO_DO_PRODUTO, TP.NOME_DO_PRODUTO  -- Agrupa por código e nome
HAVING SUM(INF.QUANTIDADE) > 394000          -- Filtra apenas produtos com quantidade vendida acima de 394.000
ORDER BY SUM(INF.QUANTIDADE) DESC;           -- Ordena do maior para o menor


-- Cria uma VIEW para armazenar a quantidade total vendida de cada produto
CREATE VIEW VW_QTD_TOTAL_PRODUTO_VENDIDA AS
SELECT 
    INF.CODIGO_DO_PRODUTO,                   -- Código do produto
    TP.NOME_DO_PRODUTO,                      -- Nome do produto
    SUM(INF.QUANTIDADE) AS QTD_TOTAL         -- Soma da quantidade total vendida
FROM ITENS_NOTAS_FISCAIS INF 
INNER JOIN TABELA_DE_PRODUTOS TP 
    ON INF.CODIGO_DO_PRODUTO = TP.CODIGO_DO_PRODUTO
GROUP BY INF.CODIGO_DO_PRODUTO, TP.NOME_DO_PRODUTO; -- Agrupamento por produto


-- Consulta a VIEW criada, filtrando produtos com quantidade total >= 394.000
SELECT 
    *
FROM VW_QTD_TOTAL_PRODUTO_VENDIDA 
WHERE QTD_TOTAL >= 394000                    -- Filtra pelo mínimo de quantidade vendida
ORDER BY QTD_TOTAL DESC;                     -- Ordena do maior para o menor
