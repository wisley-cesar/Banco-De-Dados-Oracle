-- Aprendendo SQL Oracle - Praticando as expressões lógicas
-- Exemplo de uso de expressões lógicas em consultas SQL

-- Exemplo de uso de expressões lógicas com AND e OR
SELECT 
    * 
FROM TABELA_DE_PRODUTOS
WHERE SABOR = 'Manga' OR TAMANHO LIKE '%470%';

-- Neste exemplo, a consulta retorna todos os produtos que são de sabor 'Manga' ou que possuem o tamanho contendo '470'.

SELECT 
    * 
FROM TABELA_DE_PRODUTOS
WHERE SABOR = 'Manga' AND TAMANHO LIKE '%470%';
-- Exemplo de uso de expressões lógicas com AND
-- Ele pega todos os produtos que são de sabor 'Manga' e que possuem o tamanho contendo '470'.



SELECT 
    * 
FROM TABELA_DE_PRODUTOS
WHERE NOT(SABOR = 'Manga' OR TAMANHO LIKE '%470%');
-- Exemplo de uso de expressões lógicas com NOT
-- Neste exemplo, a consulta retorna todos os produtos que não são de sabor 'Manga' e que não possuem o tamanho contendo '470'.

SELECT 
    * 
FROM TABELA_DE_PRODUTOS
WHERE NOT(SABOR = 'Manga' AND TAMANHO LIKE '%470%');
-- Exemplo de uso de expressões lógicas com NOT e AND
-- Neste exemplo, a consulta retorna todos os produtos que não são de sabor 'Manga' e que não possuem o tamanho contendo '470 ml'.


SELECT 
    * 
FROM TABELA_DE_PRODUTOS
WHERE SABOR = 'Manga' OR SABOR = 'Melancia' OR SABOR = 'Laranja';
-- neste exemplo, a consulta retorna todos os produtos que são de sabor 'Manga', 'Melancia' ou 'Laranja'.
-- Mas não é uma forma muito eficiente de escrever a consulta, pois estamos repetindo a mesma coluna várias vezes.
-- por isso, podemos simplificar usando a cláusula IN.
SELECT 
    * 
FROM TABELA_DE_PRODUTOS
WHERE SABOR IN ('Manga', 'Melancia', 'Laranja');
-- Desse jeito, a consulta retorna todos os produtos que são de sabor 'Manga', 'Melancia' ou 'Laranja'.
-- De uma forma mais simples, podemos usar a cláusula IN para especificar uma lista de valores no lugar de várias condições OR, igual a exemplo acima.
SELECT 
    * 
FROM TABELA_DE_PRODUTOS
WHERE SABOR IN ('Manga', 'Melancia', 'Laranja') AND TAMANHO = '1 Litro';
-- Neste exemplo, a consulta retorna todos os produtos que são de sabor 'Manga', 'Melancia' ou 'Laranja' e que possuem o tamanho igual a '1 Litro'.
-- Mesmo usando o in da pra usar outras expressões lógicas, como AND, OR e NOT.

SELECT 
    *
FROM TABELA_DE_CLIENTES 
WHERE CIDADE IN ('Sao Paulo', 'Rio de Janeiro') AND  IDADE >= 20;
-- Neste exemplo, a consulta retorna todos os clientes que estão na cidade de 'Sao Paulo' ou 'Rio de Janeiro' e que possuem idade maior ou igual a 20 anos.

SELECT 
    *
FROM TABELA_DE_CLIENTES 
WHERE CIDADE IN ('Sao Paulo', 'Rio de Janeiro') AND  (IDADE >= 20 AND IDADE <= 25);
-- Neste exemplo, a consulta retorna todos os clientes que estão na cidade de 'Sao Paulo' ou 'Rio de Janeiro' e que possuem idade entre 20 e 25 anos. 
-- A gente pode melhorar ainda mais usando o BETWEEN, que é uma forma mais simples de escrever a mesma consulta.
SELECT 
    *
FROM TABELA_DE_CLIENTES 
WHERE CIDADE IN ('Sao Paulo', 'Rio de Janeiro') AND  (IDADE BETWEEN 20 AND 25);
-- Neste exemplo, a consulta retorna todos os clientes que estão na cidade de 'Sao Paulo' ou 'Rio de Janeiro' e que possuem idade entre 20 e 25 anos.
-- Da pra usar o BETWEEN para especificar um intervalo de valores, assim como no exemplo acima.
