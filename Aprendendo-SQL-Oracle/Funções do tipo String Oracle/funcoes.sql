-- Selecionando apenas o nome dos clientes
SELECT nome 
FROM tabela_de_clientes;


-- Convertendo o nome para letras minúsculas
-- A função LOWER transforma todas as letras de uma string em minúsculas
SELECT 
    nome, 
    LOWER(nome) AS nome_minusculo
FROM tabela_de_clientes;


-- Convertendo o nome para letras maiúsculas
-- A função UPPER transforma todas as letras de uma string em maiúsculas
SELECT 
    nome, 
    LOWER(nome) AS nome_minusculo,  -- versão minúscula
    UPPER(nome) AS nome_maiusculo   -- versão maiúscula
FROM tabela_de_clientes;


-- Selecionando o nome do produto da tabela de produtos
SELECT NOME_DO_PRODUTO 
FROM TABELA_DE_PRODUTOS; 


-- Colocando a primeira letra de cada palavra em maiúscula
-- A função INITCAP faz a primeira letra de cada palavra ficar maiúscula e o resto minúscula
SELECT
    nome_do_produto,
    INITCAP(nome_do_produto) AS nome_formatado
FROM TABELA_DE_PRODUTOS;


-- Selecionando endereço e bairro dos clientes
SELECT 
    endereco_1,
    bairro
FROM TABELA_DE_CLIENTES;


-- Concatenando duas colunas
-- A função CONCAT junta (concatena) duas strings
-- Obs: o CONCAT só aceita 2 parâmetros. Para juntar mais de 2, precisa aninhar chamadas
-- Para incluir separadores (espaço, traço, vírgula), eles devem estar entre aspas simples ''
-- Exemplo certo: concat(concat(endereco_1,' - '), bairro)
-- Exemplo errado: concat(concat(endereco_1," - "), bairro)  ← aspas duplas não funcionam
SELECT 
    endereco_1,
    bairro,
    CONCAT(CONCAT(endereco_1,' - '), bairro) AS endereco_completo
FROM TABELA_DE_CLIENTES;


-- Concatenando várias colunas de forma mais prática
-- O operador || permite concatenar quantas strings quiser
-- Sempre usar aspas simples para separadores
-- Exemplo certo: endereco_1 || ' - ' || bairro || ' - ' || cidade
-- Exemplo errado: endereco_1 || " - " || bairro  ← aspas duplas não funcionam
SELECT 
    endereco_1 || ' - ' || bairro || ' - ' || cidade || ' - ' || estado || ' - ' || cep  AS endereco_completo
FROM TABELA_DE_CLIENTES;


-- Função LPAD
-- Adiciona caracteres à ESQUERDA de uma string até atingir um tamanho desejado
-- Parâmetros:
-- 1º = string original
-- 2º = tamanho final da string
-- 3º = caractere que será adicionado
SELECT 
    nome_do_produto,
    LPAD(nome_do_produto, 70, '*') AS produto_formatado
FROM tabela_de_produtos;


-- Função RPAD
-- Adiciona caracteres à DIREITA de uma string até atingir um tamanho desejado
SELECT 
    nome_do_produto,
    RPAD(nome_do_produto, 70, '*') AS produto_formatado
FROM tabela_de_produtos;


-- Função SUBSTR
-- Extrai uma parte de uma string (substring)
-- Parâmetros:
-- 1º = string original
-- 2º = posição inicial (contagem começa em 1)
-- 3º = quantidade de caracteres a extrair
-- Exemplo: SUBSTR('Banana', 2, 3) → 'ana'
SELECT
    nome_do_produto,
    SUBSTR(nome_do_produto, 3, 5) AS nome_do_produto_substr
FROM tabela_de_produtos;


-- Função INSTR
-- Retorna a posição onde uma substring aparece dentro de uma string
-- Se não encontrar, retorna 0
-- Exemplo: INSTR('Abacaxi', 'ca') → 3
SELECT 
    nome_do_produto,
    INSTR(nome_do_produto, 'Campo') AS posicao_campo
FROM tabela_de_produtos;


-- Buscando posição da palavra 'Mattos' no nome do cliente
SELECT 
    nome,
    INSTR(nome, 'Mattos') AS posicao_mattos
FROM tabela_de_clientes;


-- Usando INSTR para filtrar resultados
-- Aqui buscamos apenas clientes cujo nome contém 'Mattos'
-- Obs: usamos WHERE INSTR(...) <> 0 porque 0 significa "não encontrado"
SELECT 
    nome
FROM tabela_de_clientes 
WHERE INSTR(nome, 'Mattos') <> 0;


-- Função LTRIM
-- Remove espaços (ou caracteres específicos) à ESQUERDA da string
-- Exemplo: LTRIM('   abc') → 'abc'
SELECT 
    '     Wisley César   .' AS original,  
    LTRIM('     Wisley César   .') AS sem_espacos_esquerda
FROM dual;


-- Função RTRIM
-- Remove espaços (ou caracteres) à DIREITA da string
SELECT 
    '     Wisley César   ' AS original,  
    LTRIM('     Wisley César   ') AS sem_espacos_esquerda,
    RTRIM('     Wisley César   ') AS sem_espacos_direita
FROM dual;


-- Função TRIM
-- Remove espaços (ou caracteres) dos dois lados da string
SELECT 
    '     Wisley César   ' AS original,  
    LTRIM('     Wisley César   ') AS so_esquerda,
    RTRIM('     Wisley César   ') AS so_direita,
    TRIM('     Wisley César   ') AS ambos_lados
FROM dual;


-- Função REPLACE
-- Substitui parte de uma string por outra
-- Exemplo: REPLACE('Banana', 'na', 'xo') → 'Baxoxa'
-- Aqui substituímos "Litro" por "L"
-- Obs: como havia "Litro" e "Litros", o "s" ficava sobrando
-- Solução: aplicar REPLACE duas vezes, para tratar os dois casos
SELECT 
    nome_do_produto,
    REPLACE(REPLACE(nome_do_produto, 'Litro', 'L'), 'Ls', 'L') AS nome_do_produto_replace
FROM tabela_de_produtos;
