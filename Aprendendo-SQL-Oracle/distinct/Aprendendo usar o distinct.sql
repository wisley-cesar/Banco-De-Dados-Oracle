-- O distinct faz com que mostre o resultado da colunas sem repetir o valores
-- exemplo se a gente pegar o nome da cidade e o estado dela na tabela de clintes
-- se a gente so quer saber onde as cidades que a gente esta tendo cliente sem repetir nomes de cidades,
-- ai vamos usar o distinct para isso ele vai ignorar a cidades que tiver os mesmos nomes


-- Estamos pegando somente o nome da cidade que tempos clientes sem repetir o nome das cidades de dos estados
SELECT DISTINCT
CIDADE,
ESTADO
FROM TABELA_DE_CLIENTES;


-- Antes 

SELECT 
EMBALAGEM
FROM TABELA_DE_PRODUTOS;

-- depois 

SELECT DISTINCT
    EMBALAGEM
FROM TABELA_DE_PRODUTOS;

-- Note que no lugar de ficar colocando todos os produto se ele e Garrafa, Pet ou Lata e só vai mostrar os três tipos de produto que tem 


SELECT DISTINCT
    EMBALAGEM
FROM TABELA_DE_PRODUTOS WHERE SABOR = 'Maca';


SELECT DISTINCT
    SABOR,
    EMBALAGEM
FROM TABELA_DE_PRODUTOS;

-- Pegando a combinação de sabor e embalagem distintasclear
