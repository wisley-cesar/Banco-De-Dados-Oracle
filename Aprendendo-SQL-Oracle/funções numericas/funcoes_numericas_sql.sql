-- Seleciona o nome do cliente e calcula a idade
-- Aqui, "sysdate" pega a data atual e subtraímos a data de nascimento,
-- resultando na idade em dias (não em anos, apenas a diferença direta de datas).
SELECT 
    nome,
    (sysdate - data_de_nascimento) AS idade
FROM tabela_de_clientes;

-- O Floor arredonda para baixo (ou seja, pega somente a parte inteira).
-- Assim, se a idade for 32.9 anos, por exemplo, ficará apenas 32.
SELECT 
    nome,
    FLOOR((sysdate - data_de_nascimento)) AS idade
FROM tabela_de_clientes;


-- Testes de arredondamento com valores fixos (sem tabela).
SELECT 3.4 FROM DUAL; -- Apenas retorna o valor 3.4

-- ROUND arredonda para o número inteiro mais próximo:
SELECT ROUND(3.4) FROM DUAL; -- Arredonda para 3
SELECT ROUND(3.6) FROM DUAL; -- Arredonda para 4
SELECT ROUND(3.5) FROM DUAL; -- Arredonda para 4 (empata, vai para cima)

-- TRUNC sempre corta a parte decimal (arredonda para baixo, sem considerar aproximação):
SELECT TRUNC(3.4) FROM DUAL; -- Retorna 3
SELECT TRUNC(3.6) FROM DUAL; -- Retorna 3
SELECT TRUNC(3.5) FROM DUAL; -- Retorna 3

-- CEIL arredonda sempre para cima (independente da parte decimal):
SELECT CEIL(3.4) FROM DUAL; -- Retorna 4
SELECT CEIL(3.6) FROM DUAL; -- Retorna 4
SELECT CEIL(3.5) FROM DUAL; -- Retorna 4

-- FLOOR arredonda sempre para baixo:
SELECT FLOOR(3.4) FROM DUAL; -- Retorna 3
SELECT FLOOR(3.6) FROM DUAL; -- Retorna 3
SELECT FLOOR(3.5) FROM DUAL; -- Retorna 3


-- POWER(base, expoente) faz potência:
-- Exemplo: 10 elevado à quarta potência → 10 * 10 * 10 * 10 = 10000
SELECT POWER(10, 4) FROM DUAL; -- Resultado = 10000

-- EXP(n): calcula e^n (onde "e" ≈ 2.718, base dos logaritmos naturais).
-- Exemplo: e^4 ≈ 54.59
SELECT EXP(4) FROM DUAL; 

-- SQRT calcula a raiz quadrada:
SELECT SQRT(144) FROM DUAL; -- Raiz quadrada de 144 → 12

-- ABS retorna o valor absoluto (sem sinal negativo):
SELECT ABS(19) FROM DUAL;  -- Retorna 19
SELECT ABS(-19) FROM DUAL; -- Retorna 19

-- MOD(a, b) retorna o resto da divisão de "a" por "b":
-- Exemplo: 10 dividido por 3 → resto 1
SELECT MOD(10, 3) FROM DUAL; -- Resultado = 1
