----------------------------------------------------------------------------------
-- DUAL: é uma tabela especial do Oracle usada apenas para executar funções
-- ou expressões sem precisar acessar uma tabela real.
-- Exemplo: pegar a data atual do sistema.
----------------------------------------------------------------------------------
SELECT sysdate FROM dual;


----------------------------------------------------------------------------------
-- FORMATANDO A DATA ATUAL
-- A função TO_CHAR converte valores (como datas ou números) em texto (string).
-- Principais formatos:
--  dd    = dia com dois dígitos (01-31)
--  mm    = mês com dois dígitos (01-12)
--  yy    = ano com dois dígitos (24)
--  yyyy  = ano com quatro dígitos (2024)
--  hh    = hora (12h)
--  hh12  = hora (12h)
--  hh24  = hora (24h)
--  mi    = minutos
--  ss    = segundos
--  sysdate = retorna a data e hora atuais do sistema
----------------------------------------------------------------------------------
SELECT to_char(SYSDATE, 'dd/mm/yy hh:mi:ss')   AS data_formatada FROM dual;
SELECT to_char(SYSDATE, 'dd/mm/yyyy hh12:mi:ss') AS data_formatada FROM dual;
SELECT to_char(SYSDATE, 'dd/mm/yyyy hh24:mi:ss') AS data_formatada FROM dual;


----------------------------------------------------------------------------------
-- EXEMPLO: Selecionar nomes e datas de nascimento de clientes.
----------------------------------------------------------------------------------
SELECT 
    nome,
    data_de_nascimento 
FROM tabela_de_clientes;


----------------------------------------------------------------------------------
-- FORMATANDO A DATA DE NASCIMENTO
--  month = nome completo do mês (ex: Janeiro)
--  mon   = nome abreviado do mês (ex: Jan)
--  day   = nome completo do dia da semana (ex: Segunda-feira)
--  dy    = nome abreviado do dia da semana (ex: Seg)
--
-- NLS_DATE_LANGUAGE: define o idioma do resultado.
-- Obs: se não usar, o idioma padrão do banco (geralmente inglês) será aplicado.
----------------------------------------------------------------------------------
SELECT 
    nome,
    to_char(
        data_de_nascimento, 
        'dd month yyyy, day', 
        'NLS_DATE_LANGUAGE=PORTUGUESE'
    ) AS data_de_nascimento
FROM tabela_de_clientes;


----------------------------------------------------------------------------------
-- OPERAÇÕES COM DATAS
-- Podemos somar ou subtrair dias diretamente em uma data.
-- Exemplo: pegar a data atual + 114 dias.
----------------------------------------------------------------------------------
SELECT sysdate + 114 AS data_futura FROM dual;


----------------------------------------------------------------------------------
-- Exemplo com cálculo de idade (em anos aproximados).
-- O cálculo (sysdate - data_de_nascimento) retorna a diferença em dias.
-- Dividindo por 365 obtemos uma idade aproximada.
----------------------------------------------------------------------------------
SELECT 
    nome,
    idade,
    (sysdate - DATA_DE_NASCIMENTO) / 365 AS idade_aproximada,
    to_char(
        data_de_nascimento, 
        'dd month yyyy, day', 
        'NLS_DATE_LANGUAGE=PORTUGUESE'
    ) AS data_de_nascimento
FROM tabela_de_clientes;


----------------------------------------------------------------------------------
-- CÁLCULO DE IDADE MAIS PRECISO
-- Função MONTHS_BETWEEN: retorna o número de meses entre duas datas.
-- Dividindo por 12, obtemos a idade em anos.
----------------------------------------------------------------------------------
SELECT 
    nome,
    data_de_nascimento,
    idade,
    MONTHS_BETWEEN(SYSDATE, data_de_nascimento) / 12 AS idade_calculada
FROM tabela_de_clientes;


----------------------------------------------------------------------------------
-- SOMAR MESES A UMA DATA
-- ADD_MONTHS: soma ou subtrai meses de uma data.
-- Exemplo: data atual + 4 meses.
----------------------------------------------------------------------------------
SELECT 
    ADD_MONTHS(sysdate, 4) AS data_mais_quatro_meses 
FROM dual;


----------------------------------------------------------------------------------
-- PRÓXIMO DIA DA SEMANA
-- NEXT_DAY: retorna a próxima ocorrência do dia da semana informado.
-- Exemplo: próxima sexta-feira (5 representa sexta).
----------------------------------------------------------------------------------
SELECT 
    sysdate,
    next_day(sysdate, 5) AS proxima_sexta
FROM dual;


----------------------------------------------------------------------------------
-- ÚLTIMO DIA DO MÊS
-- LAST_DAY: retorna a data do último dia do mês.
----------------------------------------------------------------------------------
SELECT 
    sysdate,
    last_day(sysdate) AS ultimo_dia_do_mes,
    next_day(sysdate, 5) AS proxima_sexta
FROM dual;


----------------------------------------------------------------------------------
-- PRIMEIRO DIA DO ANO
-- TRUNC: "corta" uma data para a parte especificada (arredonda para baixo).
-- ROUND: arredonda para cima ou para baixo, dependendo da data.
-- Exemplo: truncando para o primeiro dia do ano.
----------------------------------------------------------------------------------
SELECT 
    sysdate,
    trunc(sysdate, 'year') AS primeiro_dia_do_ano
FROM dual;

SELECT 
    sysdate,
    round(sysdate, 'year') AS primeiro_dia_do_ano_arredondado
FROM dual;
