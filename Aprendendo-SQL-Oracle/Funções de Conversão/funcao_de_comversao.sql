-- Extrai apenas o mês de uma data no formato dia/mês/ano
SELECT EXTRACT(month from to_date('12/11/2025', 'dd/mm/yyyy')) as mes
FROM dual;

-- Aqui o formato da data está trocado (mês/dia/ano), 
-- então o Oracle interpreta "12/11/2025" como 11 de dezembro de 2025.
SELECT EXTRACT(year from to_date('12/11/2025', 'mm/dd/yyyy')) as mes
FROM dual;


-- TO_NUMBER converte uma string em número.
-- Porém, aqui está sendo feita uma soma com uma string diretamente, o que pode gerar erro.
-- O correto seria TO_NUMBER('10') + 10.
SELECT TO_NUMBER('10' + 10) FROM dual;


-- TO_CHAR formata valores numéricos ou datas para string.
-- Neste caso, tenta formatar '123.123' para caber em 4 dígitos (9999).
-- Se o número não couber, dá erro.
SELECT TO_CHAR('123.123', '9999') FROM dual;

-- Aqui permite até 4 dígitos antes da vírgula e 4 depois.
SELECT TO_CHAR('123.123', '9999.9999') FROM dual;

-- Formata com separador de milhar.
SELECT TO_CHAR('123.123', '999,999') FROM dual;


-- NVL substitui valores NULL por outro valor.
-- Como aqui não é nulo, retorna o próprio 10.
SELECT NVL(10,0) FROM dual;

-- Como o valor é NULL, substitui por 0.
SELECT NVL(NULL,0) FROM dual;


-- Exemplo de uso do NVL em junção de tabelas
SELECT 
    NVL(tv.nome, 'Não Encontrado') AS nome_vendedor,       -- Se o vendedor não tiver nome, mostra "Não Encontrado"
    NVL(tv.bairro, 'Não Encontrado') AS nome_bairro_vendedor, -- Se não houver bairro do vendedor, mostra "Não Encontrado"
    NVL(tc.nome, 'Não Encontrado') AS nome_cliente,        -- Se o cliente não tiver nome, mostra "Não Encontrado"
    NVL(tv.bairro, 'Não Encontrado') AS nome_bairro_cliente -- Se o cliente não tiver bairro, mostra "Não Encontrado"
FROM 
    tabela_de_vendedores tv
FULL JOIN 
    tabela_de_clientes tc
ON tc.bairro = tv.bairro;  -- Faz um FULL JOIN, trazendo todos os registros, mesmo sem correspondência


select 
'O cliente '|| tc.nome||  ' comprou '|| inf.quantidade || ' no ano de '|| EXTRACT(year from nf.data_venda)

from tabela_de_clientes tc
inner join notas_fiscais nf on tc.cpf = nf.cpf
inner join itens_notas_fiscais inf on nf.numero = inf.numero
where nf.DATA_VENDA between to_date('01/01/2016', 'dd/mm/yyyy') and to_date('31/12/2016', 'dd/mm/yyyy');



select
* 
from itens_notas_fiscais inf;

select
*
from tabela_de_vendedores;

select
* 
from tabela_de_produtos ;

select
* 
from tabela_de_clientes ;

select
*
from notas_fiscais;