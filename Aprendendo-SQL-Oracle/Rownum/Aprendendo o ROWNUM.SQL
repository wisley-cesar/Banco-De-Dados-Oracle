


SELECT
    * 
FROM TABELA_DE_PRODUTOS;

-- O Rownum cria um nova coluna na tabela que mostar os valores em sequencia com ose fosse um id que começar no 1 e vai até ...
-- Então a gente consegue com isso selecionar a quantidade de coisa que a gente quer.
SELECT ROWNUM,
 TP.*
FROM TABELA_DE_PRODUTOS TP;

-- Pegando os primeiros 5 produtos
SELECT ROWNUM, 
    TP.*
FROM TABELA_DE_PRODUTOS TP 
WHERE ROWNUM <= 5;

-- Não preciso colocar ele no inicio se agente chamar ele no filtro
SELECT 
    TP.*
FROM TABELA_DE_PRODUTOS TP 
WHERE ROWNUM <= 5;

