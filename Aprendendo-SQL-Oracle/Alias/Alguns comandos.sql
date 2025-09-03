-- Selecionando todos os campos da tabela TABELA_DE_CLIENTES
SELECT 
    *
FROM TABELA_DE_CLIENTES;

-- Pegandos os campos específicos e renomeando-os usando os aliases "AS"
SELECT
        cpf ,
        nome AS "NOME DE CLIENTE",
        bairro,
        cidade,
        estado,
        cep
FROM TABELA_DE_CLIENTES;

-- Usando um alias para a tabela TABELA_DE_CLIENTES
-- Aqui, TDC é um alias para a tabela TABELA_DE_CLIENTES
SELECT
        cpf ,
        nome AS "NOME DE CLIENTE",
        bairro,
       TDC.cidade,
        estado,
        cep
FROM TABELA_DE_CLIENTES TDC;

-- Selecionando todos os campos da tabela TABELA_DE_CLIENTES usando um alias
-- Aqui, TDC é um alias para a tabela TABELA_DE_CLIENTES
SELECT

    TDC.*
FROM TABELA_DE_CLIENTES TDC;


