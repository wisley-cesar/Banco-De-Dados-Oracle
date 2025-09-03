-- Seleciona todos os dados da tabela de vendedores
SELECT 
    * 
FROM TABELA_DE_VENDEDORES;

-- Seleciona todos os dados da tabela de notas fiscais
SELECT 
    * 
FROM NOTAS_FISCAIS;

-- Seleciona todos os dados da tabela de clientes
SELECT 
    * 
FROM TABELA_DE_CLIENTES;

-- Seleciona todos os dados da tabela de itens das notas fiscais
SELECT 
    *
FROM ITENS_NOTAS_FISCAIS;

-- Retorna o nome dos vendedores, suas matrículas e o número de notas fiscais emitidas por cada um
SELECT 
    TABELA_DE_VENDEDORES.NOME,                -- Nome do vendedor
    NOTAS_FISCAIS.MATRICULA,                  -- Matrícula do vendedor (presente também na nota fiscal)
    COUNT(*) NUMERO_NOTAS_FISCAIS             -- Conta quantas notas fiscais esse vendedor participou
FROM TABELA_DE_VENDEDORES 
INNER JOIN NOTAS_FISCAIS 
    ON TABELA_DE_VENDEDORES.MATRICULA = NOTAS_FISCAIS.MATRICULA -- Junta as tabelas comparando a matrícula
GROUP BY TABELA_DE_VENDEDORES.NOME, NOTAS_FISCAIS.MATRICULA;    -- Agrupa por nome e matrícula para contar corretamente

-- Consulta mais completa: mostra as compras de cada cliente e quem realizou a venda
SELECT 
    TC.NOME AS NOME_CLIENTE,                          -- Nome do cliente
    TC.CPF AS CPF_CLIENTE,                            -- CPF do cliente
    COUNT(*) AS NUMERO_DE_COMPRAS,                    -- Quantidade de compras realizadas (número de notas fiscais)
    SUM(INF.QUANTIDADE) AS QUANTIDADE_TOTAL,          -- Soma da quantidade de produtos comprados
    SUM(INF.PRECO) AS PRECO_TOTAL,                    -- Soma do preço de todos os itens comprados
    TV.NOME AS NOME_VENDEDOR                          -- Nome do vendedor responsável pelas vendas
FROM TABELA_DE_CLIENTES TC                            -- Tabela de clientes (apelidada como TC)
INNER JOIN NOTAS_FISCAIS NF 
    ON NF.CPF = TC.CPF                                -- Junta com as notas fiscais usando o CPF do cliente
INNER JOIN TABELA_DE_VENDEDORES TV 
    ON TV.MATRICULA = NF.MATRICULA                    -- Junta com os vendedores usando a matrícula
INNER JOIN ITENS_NOTAS_FISCAIS INF 
    ON INF.NUMERO = NF.NUMERO                         -- Junta com os itens das notas usando o número da nota
GROUP BY TC.NOME, TC.CPF, TV.NOME;                    -- Agrupa os resultados por cliente e vendedor
