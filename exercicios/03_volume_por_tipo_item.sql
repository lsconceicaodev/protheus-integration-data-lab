/* Objetivo: A controladoria quer saber quanto foi vendido (soma do valor total dos itens) agrupado por tipo de produto (PA vs SV). 
(Atenção: o que deve acontecer com o item PROD-ERR-99 que não tem cadastro na SB1010? Trate para não aparecer nulo).

Conceito: Utilizei o SUM para pegar o total de itens vendidos, enfatizando com COALESCE os itens que estavam sem NF e sem cadastro no banco. */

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