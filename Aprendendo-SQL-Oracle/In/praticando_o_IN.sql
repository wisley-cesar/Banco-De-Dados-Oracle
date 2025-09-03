-- Seleciona todos os bairros distintos (sem repetição) da tabela de vendedores
SELECT DISTINCT bairro 
FROM tabela_de_vendedores;

-- Seleciona todos os clientes que moram em bairros específicos
-- A cláusula IN lista os bairros de interesse manualmente
SELECT * 
FROM tabela_de_clientes 
WHERE bairro IN (
    'Tijuca',
    'Jardins',
    'Copacabana',
    'Santo Amaro'
);

-- Seleciona todos os clientes que moram em bairros onde existem vendedores
-- Aqui, o IN utiliza uma subconsulta que retorna todos os bairros da tabela de vendedores
-- Ou seja, pega apenas clientes que moram em um bairro que também está na lista de bairros de vendedores
SELECT * 
FROM tabela_de_clientes 
WHERE bairro IN (
    SELECT bairro 
    FROM tabela_de_vendedores
);
