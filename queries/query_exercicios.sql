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

SELECT
*
FROM SA1010 SA1
WHERE
SA1.D_E_L_E_T_ = ' '
