-- Aprendendo o WHERE em SQL
-- O WHERE é usado para filtrar registros que atendem a uma condição específica.
SELECT 
    *
FROM TABELA_DE_CLIENTES;
-- Retorna todos os registros da tabela TABELA_DE_CLIENTES.

SELECT *
FROM TABELA_DE_CLIENTES
WHERE 1 = 1;
-- Retorna todos os registros, pois a condição é sempre verdadeira.
-- Como você poder ver, as duas consultas acima são equivalentes.

SELECT *
FROM TABELA_DE_CLIENTES
WHERE CIDADE = 'Sao Paulo';
-- Retorna todos os registros onde a cidade é São Paulo.

SELECT *
FROM TABELA_DE_CLIENTES
WHERE CIDADE LIKE '%Sao%';
-- Retorna todos os registros onde a cidade é São Paulo.


-- as '' são usadas para indicar que o valor é uma string. Já as "" são usadas para indicar que o valor é um alias.

SELECT *
FROM TABELA_DE_PRODUTOS WHERE 
CODIGO_DO_PRODUTO = '290478';
-- Retorna todos os registros onde o código do produto é 290478.

SELECT 
    *
FROM TABELA_DE_PRODUTOS
WHERE SABOR = 'Laranja';
-- Retorna todos os registros onde o sabor do produto é Laranja.

SELECT 
    * 
FROM TABELA_DE_PRODUTOS
WHERE EMBALAGEM = 'PET';
-- Retorna todos os registros onde a embalagem do produto é PET.

SELECT 
    * 
FROM TABELA_DE_PRODUTOS
WHERE EMBALAGEM = 'pet';
-- Ele não retorna nenhum registro, pois a comparação é case-sensitive (sensível a maiúsculas e minúsculas).



