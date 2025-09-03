-- Complemente este relatório, listando somente os que tiveram 
--vendas inválidas e calculando a diferença entre o limite de 
--venda máximo e o realizado, em percentuais. 

-- Seleciona todos os registros da tabela de clientes
SELECT * 
FROM tabela_de_clientes;


-- Seleciona todos os registros da tabela de notas fiscais
SELECT * 
FROM notas_fiscais;


-- Seleciona todos os registros da tabela de itens das notas fiscais
SELECT * 
FROM ITENS_NOTAS_FISCAIS;  


-- Consulta agregada: soma a quantidade de produtos vendidos por CPF e mês/ano
SELECT 
    nf.CPF,                                     -- CPF do cliente
    to_char(nf.data_venda,'MM-YYYY') as mes_ano, -- Converte a data da venda para formato MÊS-ANO
    sum(inf.quantidade) as quantidade_total     -- Soma total da quantidade de produtos vendidos
FROM  notas_fiscais nf 
INNER JOIN itens_notas_fiscais inf             -- Junta cada nota fiscal com seus itens
    ON inf.numero = nf.numero
GROUP BY nf.CPF, to_char(nf.data_venda,'MM-YYYY'); -- Agrupa por cliente e mês/ano


-- Consulta simples mostrando CPF, nome e volume de compra de cada cliente
SELECT 
    cpf, 
    nome, 
    volume_de_compra 
FROM tabela_de_clientes;


-- Consulta com subquery (junção de clientes com vendas totais por mês)
SELECT
    tc.nome,             -- Nome do cliente
    tc.cpf,              -- CPF do cliente
    tv.mes_ano,          -- Mês e ano da venda (da subquery)
    tc.volume_de_compra, -- Volume de compra registrado no cliente
    tv.quantidade_total  -- Quantidade total de produtos vendidos (da subquery)
FROM tabela_de_clientes tc 
INNER JOIN (
    -- Subquery: calcula a quantidade total vendida por cliente e mês
    SELECT 
        nf.CPF, 
        to_char(nf.data_venda,'MM-YYYY') as mes_ano, 
        sum(inf.quantidade) as quantidade_total
    FROM notas_fiscais nf 
    INNER JOIN itens_notas_fiscais inf 
        ON inf.numero = nf.numero
    GROUP BY nf.CPF, to_char(nf.data_venda,'MM-YYYY')
) tv 
    ON tv.cpf = tc.cpf; -- Faz a junção da subquery com a tabela de clientes pelo CPF


-- Consulta final com cálculo percentual e classificação
SELECT
    tc.nome,                               -- Nome do cliente
    tc.cpf,                                -- CPF do cliente
    tv.mes_ano,                            -- Mês/ano da venda
    tc.volume_de_compra,                   -- Volume de compra do cliente
    tv.quantidade_total,                   -- Quantidade total de produtos vendidos
    -- Calcula a diferença percentual entre volume de compra e quantidade total vendida
    round((1 - (volume_de_compra / quantidade_total)) * 100, 2) || ' %' as valor_percentual,
    -- Classifica se a venda é válida ou inválida
    (CASE 
        WHEN tc.volume_de_compra >= tv.quantidade_total THEN 'VENDAS VÁLIDAS'
        ELSE 'VENDAS INVÁLIDAS' 
     END) as Resultado
FROM tabela_de_clientes tc 
INNER JOIN (
    -- Subquery: soma a quantidade de produtos vendidos por cliente e mês
    SELECT 
        nf.CPF, 
        to_char(nf.data_venda,'MM-YYYY') as mes_ano, 
        sum(inf.quantidade) as quantidade_total
    FROM notas_fiscais nf 
    INNER JOIN itens_notas_fiscais inf 
    
        ON inf.numero = nf.numero
    GROUP BY nf.CPF, to_char(nf.data_venda,'MM-YYYY')
) tv 
    ON tv.cpf = tc.cpf
-- Filtra apenas os clientes cujo volume de compra é menor que a quantidade total vendida
WHERE (volume_de_compra - quantidade_total) < 0;
