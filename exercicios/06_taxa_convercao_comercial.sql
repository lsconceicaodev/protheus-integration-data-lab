/* Objetivo: A gerência de vendas quer saber, em uma única consulta agrupada, quantos pedidos ativos já foram faturados (possuem nota fiscal 
preenchida) e quantos ainda estão pendentes de faturamento, além do valor total de itens em cada grupo.

Conceito: Seleção de colunas com base no pedido de NFs emitidas com descrição de pendentes para validação da gerencia. */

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