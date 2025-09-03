-- Fórmulas matemáticas em SQL (também chamadas de funções agregadas):
-- SUM -> Soma os valores de uma coluna
-- AVG -> Calcula a média dos valores
-- MAX -> Retorna o maior valor
-- MIN -> Retorna o menor valor
-- Essas funções operam sobre um conjunto de registros

-- Consulta 1: Seleciona todos os registros da tabela
-- O asterisco (*) significa "todas as colunas"
SELECT 
    *
FROM TABELA_DE_CLIENTES;

-- Consulta 2: Seleciona combinações únicas de cidade e idade
-- DISTINCT elimina registros duplicados nas colunas especificadas
-- Aqui, estamos visualizando apenas uma vez cada combinação de cidade + idade
SELECT DISTINCT 
    CIDADE,
    IDADE
FROM TABELA_DE_CLIENTES 
ORDER BY CIDADE, IDADE;

-- Consulta 3: Soma as idades de todos os clientes agrupados por cidade
-- GROUP BY é obrigatório porque estamos usando uma coluna "normal" (CIDADE)
-- junto com uma função agregada (SUM(IDADE))
-- OBS: O uso de DISTINCT é redundante aqui, pois o GROUP BY já agrupa
SELECT DISTINCT 
    CIDADE,
    SUM(IDADE)
FROM TABELA_DE_CLIENTES 
GROUP BY CIDADE
ORDER BY CIDADE;

-- Consulta 4: Soma os volumes de compra e os limites de crédito por cidade
-- As funções SUM aplicam cálculos dentro de cada grupo (cidade)
-- Cada linha do resultado representa uma cidade e seus totais
SELECT  
    CIDADE,
    SUM(VOLUME_DE_COMPRA) AS VALOR_TOTAL_DE_COMPRA,      -- Soma o valor total de compras por cidade
    SUM(LIMITE_DE_CREDITO) AS VALOR_TOTAL_DE_CREDITO     -- Soma o limite de crédito por cidade
FROM TABELA_DE_CLIENTES 
GROUP BY CIDADE
ORDER BY CIDADE;

-- Consulta 5: Soma o limite de crédito e a idade total por cidade
-- GROUP BY é necessário porque temos CIDADE (coluna normal) com funções agregadas
-- Cada cidade terá sua soma total de limite e soma de idades
SELECT 
    CIDADE, 
    SUM(LIMITE_DE_CREDITO),   -- Soma o limite de crédito por cidade
    SUM(IDADE)                -- Soma a idade de todos os clientes por cidade
FROM TABELA_DE_CLIENTES 
GROUP BY CIDADE 
ORDER BY CIDADE;

-- Consulta 6: Mostra o maior preço de lista por tipo de embalagem
-- MAX retorna o maior valor da coluna PRECO_DE_LISTA em cada grupo de EMBALAGEM
-- GROUP BY é necessário para agrupar por embalagem
SELECT 
    EMBALAGEM,
    MAX(PRECO_DE_LISTA)
FROM TABELA_DE_PRODUTOS
GROUP BY EMBALAGEM 
ORDER BY EMBALAGEM;

-- Consulta 7: Lista os produtos com suas respectivas embalagens
-- Não há uso de funções agregadas aqui, apenas ordenação por EMBALAGEM
SELECT 
    EMBALAGEM,
    NOME_DO_PRODUTO
FROM TABELA_DE_PRODUTOS
ORDER BY EMBALAGEM;

-- Consulta 8: Conta quantos produtos existem por tipo de embalagem
-- COUNT(*) retorna a quantidade de registros em cada grupo de EMBALAGEM
-- GROUP BY é necessário para agrupar os registros por embalagem
SELECT 
    EMBALAGEM,
    COUNT(*)
FROM TABELA_DE_PRODUTOS
GROUP BY EMBALAGEM
ORDER BY EMBALAGEM;

-- Consulta 9: Conta quantos produtos de sabor 'Laranja' existem por embalagem
-- A cláusula WHERE filtra os produtos de sabor 'Laranja'
-- COUNT(*) conta quantos existem por embalagem
-- GROUP BY é necessário para agrupar por EMBALAGEM
SELECT 
    EMBALAGEM,
    COUNT(*) AS QTD_PRODUTO
FROM TABELA_DE_PRODUTOS 
WHERE SABOR = 'Laranja'
GROUP BY EMBALAGEM
ORDER BY EMBALAGEM;

-- Consulta 10: Conta quantos produtos de sabor 'Laranja' existem por embalagem e nome
-- Esta consulta detalha ainda mais, agrupando por EMBALAGEM e NOME_DO_PRODUTO
-- GROUP BY precisa incluir todas as colunas fora da função agregada (EMBALAGEM e NOME_DO_PRODUTO)
SELECT 
    EMBALAGEM,
    NOME_DO_PRODUTO,
    COUNT(*) AS QTD_PRODUTO
FROM TABELA_DE_PRODUTOS 
WHERE SABOR = 'Laranja'
GROUP BY EMBALAGEM, NOME_DO_PRODUTO
ORDER BY EMBALAGEM;


-- ATIVIDADE
SELECT 
    COUNT(QUANTIDADE) AS QTD_TOTAL
from ITENS_NOTAS_FISCAIS
WHERE QUANTIDADE = 99

ORDER BY QUANTIDADE DESC;


SELECT 
COUNT(*)
FROM ITENS_NOTAS_FISCAIS
WHERE CODIGO_DO_PRODUTO IN ('1101035')
AND QUANTIDADE = 99;