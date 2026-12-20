/* Objetivo: A gerência de vendas quer saber, em uma única consulta agrupada, quantos pedidos ativos já foram faturados (possuem nota fiscal 
preenchida) e quantos ainda estão pendentes de faturamento, além do valor total de itens em cada grupo.

Conceito: Seleção de colunas com base no pedido de NFs emitidas com descrição de pendentes para validação da gerencia. */

SELECT
COUNT(DISTINCT SC5.C5_NUM) AS PEDIDO, -- Conta destinguindo cada pedido
SUM(SC6.C6_VALOR) AS VALOR, -- Valor somado da coluna C6_VALOR
CASE
WHEN TRIM(SC5.C5_NOTA) <> '' THEN 'FATURADO' ELSE 'PENDENTE DE FATURAMENTO' -- Condição para achar os itens solicitados sem trazer NULL ou espaços vazios.
END AS STATUS_FINANCEIRO
FROM SC5010 SC5
LEFT JOIN SC6010 SC6
ON SC6.C6_FILIAL = SC5.C5_FILIAL
AND SC6.C6_NUM = SC5.C5_NUM
AND SC6.C6_NOTA = SC5.C5_NOTA
AND SC6.D_E_L_E_T_ = ' '
WHERE
SC5.D_E_L_E_T_ = ' '
GROUP BY -- Para o resultado aparecer em um só relatório agrupado, é necessário reescrever toda a expressão do CASE WHEN para trazer a condição para o agrupamento.
CASE
WHEN TRIM(SC5.C5_NOTA) <> '' THEN 'FATURADO' ELSE 'PENDENTE DE FATURAMENTO'
END
ORDER BY -- Ordena por nota 
SC5.C5_NOTA ASC;