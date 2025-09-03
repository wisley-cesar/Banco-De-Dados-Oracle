-- Filtros quantitativos e lógicos
-- O WHERE é usado para filtrar registros que atendem a uma condição específica.
-- Maior (>),
-- Menor (<),
-- Maior ou igual (>=),
-- Menor ou igual (<=),
-- Igual (=),
-- Diferente (<> )
-- Entre (BETWEEN)

SELECT 
    * 
FROM TABELA_DE_CLIENTES 
WHERE IDADE > 18;
-- Retorna todos os registros onde a idade é maior que 18.

SELECT 
    * 
FROM TABELA_DE_CLIENTES 
WHERE IDADE = 18;
-- Retorna todos os registros onde a idade é igual a 18.

SELECT 
    * 
FROM TABELA_DE_CLIENTES 
WHERE IDADE < 18;
-- Retorna todos os registros onde a idade é menor que 18.

SELECT 
    *
FROM TABELA_DE_CLIENTES
WHERE IDADE >= 18;
-- Retorna todos os registros onde a idade é maior ou igual a 18.

SELECT 
    *
FROM TABELA_DE_CLIENTES
WHERE IDADE <> 18;
-- Retorna todos os registros onde a idade é diferente de 18.

SELECT 
    *
FROM TABELA_DE_CLIENTES
WHERE IDADE BETWEEN 18 AND 25;
-- Retorna todos os registros onde a idade está entre 18 e 25

select 
    * 
from TABELA_DE_CLIENTES
WHERE DATA_DE_NASCIMENTO >= '24/01/90';
-- Retorna todos os registros onde a data de nascimento é maior ou igual a 24/01/90.

select 
    * 
from TABELA_DE_CLIENTES
WHERE DATA_DE_NASCIMENTO >= TO_DATE( '24/01/1990', 'DD/MM/YYYY');
-- Retorna todos os registros onde a data de nascimento é maior ou igual a 24/01/1990 so que agora estamos usando a função TO_DATE para converter a string em uma data.


select 
    * 
from TABELA_DE_CLIENTES
WHERE DATA_DE_NASCIMENTO >= TO_DATE( '01/24/1990', 'MM/DD/YYYY');
-- Retorna todos os registros onde a data de nascimento é maior ou igual a 24/01/1990 so que agora estamos usando a função TO_DATE para converter a string em uma data.
-- A diferença é que agora estamos usando o formato MM/DD/YYYY, ou seja, mês/dia/ano.
-- Por mais, que no banco de dados a data esteja armazenada no formato DD/MM/YYYY, o Oracle permite que você converta a string para o formato desejado usando a função TO_DATE,
-- e mesmo você colocando no formato errado, ele vai converter a string para o formato correto.

SELECT 
    *
FROM TABELA_DE_CLIENTES
WHERE DATA_DE_NASCIMENTO BETWEEN TO_DATE( '01/24/1990', 'MM/DD/YYYY') AND TO_DATE( '01/24/2000', 'MM/DD/YYYY');
-- Retorna todos os registros onde a data de nascimento está entre 24/01/199

SELECT 
    * 
FROM TABELA_DE_CLIENTES
WHERE BAIRRO >= 'Lapa';
-- Retorna todos os registros onde o bairro é maior que Lapa.
