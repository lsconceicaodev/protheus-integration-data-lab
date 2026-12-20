/* Objetivo: A controladoria quer saber quanto foi vendido (soma do valor total dos itens) agrupado por tipo de produto (PA vs SV). 
(Atenção: o que deve acontecer com o item PROD-ERR-99 que não tem cadastro na SB1010? Trate para não aparecer nulo).

Conceito: Utilizei o SUM para somar os valores que aparecem na coluna C6_VALOR, o COALESCE... para informar se o cadastro do produto é válido
(chamado dentro do LEFT em B1_COD = C6_PRODUTO). Agrupado por filial e tipo mantendo a mesma sintaxe por serem os dois unicos itens sem SUM */

SELECT
SC6.C6_FILIAL AS FILIAL,
SUM(SC6.C6_VALOR) AS TOTAL_VENDAS,
COALESCE(NULLIF(TRIM(SB1.B1_TIPO), ''), 'PRODUTO NAO CADASTRADO') AS TIPO_SERVICO
FROM SC6010 SC6
LEFT JOIN SB1010 SB1
ON SB1.B1_FILIAL = SC6.C6_FILIAL
AND SB1.B1_COD = SC6.C6_PRODUTO -- Indica para o TIPO se o produto esta cadastrado
AND SB1.D_E_L_E_T_ = ' '
WHERE
SC6.D_E_L_E_T_ = ' '
GROUP BY
SC6.C6_FILIAL,
COALESCE(NULLIF(TRIM(SB1.B1_TIPO), ''), 'PRODUTO NAO CADASTRADO') -- Reafirma qual tipo de produto validando se tem NULL.
;