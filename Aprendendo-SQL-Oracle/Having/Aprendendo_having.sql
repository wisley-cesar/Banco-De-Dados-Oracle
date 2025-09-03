-- Consulta 1: Seleciona todos os registros e colunas da tabela TABELA_DE_CLIENTES
-- O asterisco (*) significa "todas as colunas"
SELECT 
    * 
FROM TABELA_DE_CLIENTES;

-- Consulta 2: Soma o limite de crédito por estado
-- SUM(LIMITE_DE_CREDITO): calcula o total do limite por grupo
-- GROUP BY ESTADO: agrupa os dados por estado, ou seja, soma separadamente para cada estado
SELECT 
    ESTADO,
    SUM(LIMITE_DE_CREDITO) AS LIMITE_TOTAL
FROM TABELA_DE_CLIENTES
GROUP BY ESTADO;

-- Consulta 3: Soma o limite de crédito por estado e filtra somente os que possuem soma maior ou igual a 900000
-- GROUP BY ESTADO: agrupa os dados por estado
-- HAVING: filtra os grupos após a agregação (diferente do WHERE que filtra antes da agregação)
SELECT 
    ESTADO,
    SUM(LIMITE_DE_CREDITO) AS LIMITE_TOTAL
FROM TABELA_DE_CLIENTES
GROUP BY ESTADO
HAVING SUM(LIMITE_DE_CREDITO) >= 900000;

-- Consulta 4: Mostra o maior e menor preço de lista para cada tipo de embalagem
-- WHERE PRECO_DE_LISTA >= 10: filtra os produtos com preço de lista igual ou maior que 10 (antes da agregação)
-- GROUP BY EMBALAGEM: agrupa os produtos por tipo de embalagem
-- MAX e MIN: retornam o maior e menor valor de cada grupo de embalagem
-- HAVING MAX(...) >= 15: exibe apenas as embalagens onde o maior preço é maior ou igual a 15 (após a agregação)
SELECT 
    EMBALAGEM,
    MAX(PRECO_DE_LISTA) AS MAIOR_PRECO,
    MIN(PRECO_DE_LISTA) AS MENOR_PRECO 
FROM TABELA_DE_PRODUTOS
WHERE PRECO_DE_LISTA >= 10
GROUP BY EMBALAGEM
HAVING MAX(PRECO_DE_LISTA) >= 15;

-- 01 ATIVIDADE
-- Consulta que soma a quantidade total vendida para cada produto
-- GROUP BY CODIGO_DO_PRODUTO: agrupa os dados por produto
-- SUM(QUANTIDADE): soma as quantidades vendidas de cada produto
-- ORDER BY QUANTIDADE_TOTAL DESC: ordena do produto mais vendido para o menos vendido
SELECT
    CODIGO_DO_PRODUTO,
    SUM(QUANTIDADE) AS QUANTIDADE_TOTAL
FROM ITENS_NOTAS_FISCAIS
GROUP BY CODIGO_DO_PRODUTO
ORDER BY QUANTIDADE_TOTAL DESC;

-- 02 ATIVIDADE
-- Mesma consulta da anterior, porém filtrando apenas os produtos com quantidade total vendida maior que 394000
-- HAVING SUM(QUANTIDADE) > 394000: filtra os grupos depois de somar, ou seja, só mostra produtos com vendas muito altas
SELECT
    CODIGO_DO_PRODUTO,
    SUM(QUANTIDADE) AS QUANTIDADE_TOTAL
FROM ITENS_NOTAS_FISCAIS
GROUP BY CODIGO_DO_PRODUTO
HAVING SUM(QUANTIDADE) > 394000
ORDER BY QUANTIDADE_TOTAL DESC;
