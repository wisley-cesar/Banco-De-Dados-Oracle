-- Pegando to todos os produto que começão com alguma coisa e termina com limão
-- Assim essa consulta ainda vai servir se for lançado um novo produto que vai limão
-- exemplo Abacaxi/Limão se ele for adicionado,  agente vai conseguir pegar ainda ele com essa consulta 
SELECT
    *
FROM TABELA_DE_PRODUTOS 
WHERE SABOR  like('%Limao');


 
-- Pegando todos os nome que tem o sobre nome Silva 


-- Seleciona o número total de registros (linhas) que atendem ao filtro abaixo
SELECT 
  COUNT(*) AS Total_Silvas  -- Conta quantas vezes nomes com "Silva" aparecem e dá o nome 'Total_Silvas' à coluna do resultado
FROM 
  TABELA_DE_CLIENTES         -- Informa de qual tabela os dados estão sendo consultados
WHERE 
  NOME LIKE '%Silva%';       -- Filtra apenas os registros em que a coluna NOME contém "Silva" (em qualquer posição do texto)
