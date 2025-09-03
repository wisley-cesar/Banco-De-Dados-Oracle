-- ===========================================
-- CONSULTA 1: Classificação de produtos por preço
-- ===========================================

-- Seleciona o nome do produto, o preço de lista e uma classificação com base no preço
SELECT 
    nome_do_produto,          -- Nome do produto listado na tabela
    preco_de_lista,           -- Preço de venda ou lista do produto
    (
        -- CASE WHEN: estrutura condicional no SQL que funciona como um IF/ELSE
        -- Avalia o valor do preço de lista e retorna uma string com a classificação
        CASE 
            -- Se o preço for maior ou igual a 12, classifica como "PRODUTO CARO"
            WHEN preco_de_lista >= 12 THEN 'PRODUTO CARO'
            
            -- Se o preço for maior ou igual a 7 e menor que 12, classifica como "PRODUTO EM CONTA"
            WHEN preco_de_lista >= 7 AND preco_de_lista < 12 THEN 'PRODUTO EM CONTA'
            
            -- Se o preço for menor que 7, classifica como "PRECO BARATO"
            ELSE 'PRECO BARATO'
        END
    ) AS CLASIFICACAO         -- Nome da nova coluna que será exibida na consulta
FROM tabela_de_produtos       -- Tabela de onde os dados serão extraídos
ORDER BY CLASIFICACAO;        -- Ordena o resultado pela coluna de classificação (ordem alfabética)

-- ===========================================
-- CONSULTA 2: Classificação de limite de crédito dos clientes
-- ===========================================

-- Seleciona o nome, cidade, idade e limite de crédito de cada cliente,
-- além de uma classificação baseada nesse limite
SELECT 
    NOME,                     -- Nome do cliente
    CIDADE,                   -- Cidade onde o cliente reside
    IDADE,                    -- Idade do cliente
    LIMITE_DE_CREDITO,        -- Valor do limite de crédito do cliente
    (
        -- CASE WHEN para classificar o valor do limite de crédito
        CASE 
            -- Se o limite for maior ou igual a 100.000, classifica como "LIMITE ALTO"
            WHEN LIMITE_DE_CREDITO >= 150000 THEN 'LIMITE ALTO'

            -- Se o limite for entre 110.000 e 149.999, classifica como "LIMITE BOM"
            WHEN LIMITE_DE_CREDITO >= 110000 THEN 'LIMITE BOM'

            -- Qualquer valor abaixo de 110.000, classifica como "LIMITE BAIXO"
            ELSE 'LIMITE BAIXO'
        END
    ) AS CLASIFICACAO_DE_LIMITE   -- Nome da nova coluna com a classificação do limite
FROM TABELA_DE_CLIENTES           -- Tabela de onde os dados serão extraídos
ORDER BY 
    CLASIFICACAO_DE_LIMITE,       -- Primeiro ordena pela classificação do limite
    CIDADE,                       -- Depois pela cidade
    IDADE;                        -- E por fim pela idade do cliente
