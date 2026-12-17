-- Objetivo: O setor comercial quer identificar apenas os clientes ativos cuja soma total de pedidos (considerando apenas pedidos ativos) ultrapasse R$ 3.000,00.

-- Conceito: Consultei as 3 tabelas pelo terminal (SELECT * FROM TABLE WHERE...) e entendi que precisava cruzar as tabelas pra trazer a informação de cliente e pedido. Somei (SUM) o valor no SELECT e trouxe a condicional no WHERE. O AND me deixou filtrar por itens logicamente ativos.

SELECT
SC5.C5_NUM AS PEDIDO,
SC5.C5_CLIENTE AS COD_CLIENTE,
COALESCE(NULLIF(TRIM(SA1.A1_NOME), ''), 'CLIENTE NAO CADASTRADO') AS NOME_CLIENTE,
SUM(SC6.C6_VALOR) AS VALOR
FROM SC5010 SC5
LEFT JOIN SC6010 SC6
ON SC6.C6_NUM = SC5.C5_NUM
AND SC6.D_E_L_E_T_ = ' '
LEFT JOIN SA1010 SA1
ON SA1.A1_COD = SC5.C5_CLIENTE
AND SA1.D_E_L_E_T_ = ' '
WHERE
SC6.C6_VALOR >= 3000
GROUP BY
SC5.C5_CLIENTE;