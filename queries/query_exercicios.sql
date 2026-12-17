-- 1 ->  Listar somente itens de 'Serviço' (SV) ativos. O pedido exige colunas de Código, Descrição e Serviço; colocados em ordem alfabetica pela descrição. 
/*
SELECT
    SB1.B1_COD AS CODIGO,
    SB1.B1_DESC AS DESCRICAO,
    SB1.B1_TIPO AS SERVICO
FROM 
    SB1010 SB1 -- Tabela de produtos
WHERE
    SB1.B1_TIPO = 'SV' -- Condição do filtro
ORDER BY
SB1.B1_DESC ASC;
*/

/*
-- 2 Extração dos dados com exceção dos que tem UF SP, apresentando colunas de Código, Loja, Nome e UF.
SELECT
SA1.A1_COD AS CODIGO,
SA1.A1_LOJA AS LOJA,
SA1.A1_NOME AS NOME,
SA1.A1_EST AS UF
FROM SA1010 SA1 -- Tabela de clientes
WHERE
SA1.A1_EST != 'SP' -- uso de operador de negação !=
ORDER BY
SA1.A1_COD ASC;
*/

/*
-- 3 Seleção de colunas para trazer as entidades solicitadas, CASE WHEN para condicionar a consulta com descrição e INNER JOIN para trazer das duas bases a mesma filial das duas bases. 
SELECT
    SE1.E1_FILIAL AS FILIAL,
    SE1.E1_NUM AS NOTA_FISCAL,
    COALESCE(NULLIF(TRIM(SA1.A1_NOME), ''), 'NAO CADASTRADO') AS NOME_CLIENTE,
    SE1.E1_VALOR AS VALOR_ORIGINAL,
    SE1.E1_SALDO AS SALDO_ABERTO,
CASE
    WHEN SE1.E1_SALDO = NULL THEN 'BAIXADO PARCIALMENTE'
    WHEN SE1.E1_SALDO = 0 THEN 'QUITADO'
    ELSE 'ABERTO INTEGRAL'
    END AS STATUS_FINANCEIRO
FROM SE1010 SE1
    INNER JOIN SA1010 SA1
    ON SE1.E1_FILIAL = SA1.A1_FILIAL
    AND SE1.D_E_L_E_T_ = ' '
WHERE
    SA1.D_E_L_E_T_ = ' '
ORDER BY
    SE1.E1_NUM ASC;
*/

/*
-- 4 Seleção de colunas com base no pedido de NFs emitidas com descrição de pendentes para validação da gerencia. 
SELECT
SC5.C5_NUM AS PEDIDO,
SC5.C5_CLIENTE AS COD_CLIENTE,
COALESCE(NULLIF(TRIM(SC5.C5_NOTA), ''), 'PENDENTE DE FATURAMENTO') AS STATUS_FATURAMENTO,
COALESCE(NULLIF(TRIM(SC5.C5_SERIE), ''), 'PENDENTE')  AS QTDE_ITEM
FROM SC5010 SC5
WHERE
SC5.D_E_L_E_T_ = ' '
ORDER BY
SC5.C5_NUM ASC;
*/


/* -- Aqui eu busquei pelo Anti-Join o que não tinha nenhum pedido, e percebi que não me retornava nada por duas razões: 
Primeira que não tinha nenhum cliente sem pedido
Segunda que havia sim cliente sem pedido mas estava sem cadastro
Essa query roda mas não trás resultado
SELECT
COALESCE(NULLIF(TRIM(SA1.A1_COD), ''), 'CLIENTE NAO CADASTRADO') AS COD_CLIENTE,
COALESCE(NULLIF(TRIM(SA1.A1_NOME), ''), 'CLIENTE NAO CADASTRADO') AS NOME_CLIENTE
FROM SA1010 SA1
LEFT JOIN SC5010 SC5
ON SC5.C5_CLIENTE = SA1.A1_COD
AND SC5.D_E_L_E_T_ = ' '
WHERE
SA1.D_E_L_E_T_ = ' '
ORDER BY
SA1.A1_COD ASC;


-- Essa query eu criei pra trazer a informação do cliente que estava sem cadastro com a descrição de 'Cliente não cadastrado'.
-- Dessa forma, a equipe de CRM consegue validar com os responsáveis por cadastro a ação necessária para ajuste (cadastrar o cliente)
SELECT
SC5.C5_CLIENTE AS COD_CLIENTE,
SC5.C5_NOTA AS NOTAS_GERADAS,
COALESCE(NULLIF(TRIM(SA1.A1_COD), ''), 'CLIENTE NAO CADASTRADO') AS INFO_CADASTRAL
FROM SC5010 SC5
LEFT JOIN SA1010 SA1
ON SA1.A1_COD = SC5.C5_CLIENTE
WHERE
SC5.D_E_L_E_T_ = ' '
GROUP BY
SC5.C5_CLIENTE;
*/

/*
SELECT
SC5.C5_NUM AS PEDIDO,
SC5.C5_CLIENTE AS CLIENTE,
SC5.C5_NOTA AS NOTA_FISCAL,
COALESCE(NULLIF(TRIM(SF2.F2_DOC), ''), 'NOTA PENDENTE/EXCLUIDA') AS STATUS_NF
FROM SC5010 SC5
LEFT JOIN SF2010 SF2
ON SF2.F2_DOC = SC5.C5_NOTA
WHERE
SF2.F2_DOC IS NULL;

*/

SELECT
SC6.C6_PRODUTO AS PRODUTO,
SUM(SC6.C6_VALOR) AS TOTAL_VENDAS,
COALESCE(NULLIF(TRIM(SC6.C6_NOTA), ''), 'NOTA NAO EMITIDA') AS NF,
COALESCE(NULLIF(TRIM(SB1.B1_TIPO), ''), 'PRODUTO NAO CADASTRADO') AS TIPO_SERVICO
FROM SC6010 SC6
LEFT JOIN SB1010 SB1
ON SB1.B1_COD = SC6.C6_PRODUTO
AND SB1.D_E_L_E_T_ = ' '
WHERE
SC6.D_E_L_E_T_ = ' '
GROUP BY
SB1.B1_TIPO;