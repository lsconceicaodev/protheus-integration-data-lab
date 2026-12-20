/* Objetivo: O setor comercial quer identificar apenas os clientes ativos cuja soma total de pedidos
 (considerando apenas pedidos ativos) ultrapasse R$ 3.000,00.

Conceito: Após consultar as 3 tabelas, cruzei as colunas que se conversavam estabelecendo as conexões por LEFT JOIN puxando as informações
da tabela principal (SC5). Utilizei o HAVING com SUM para somar e passar pelo validador de valor (> 3000).*/

SELECT
SC5.C5_CLIENTE AS COD_CLIENTE,
COALESCE(NULLIF(TRIM(SA1.A1_NOME), ''), 'CLIENTE NAO CADASTRADO') AS NOME_CLIENTE,
SUM(SC6.C6_VALOR) AS VALOR
FROM SC5010 SC5
LEFT JOIN SC6010 SC6
ON SC6.C6_FILIAL = SC5.C5_FILIAL -- Valida se o coluna filial tem as mesmas informações ou é NULL
AND SC6.C6_NUM = SC5.C5_NUM -- Valida se o coluna NUM tem as mesmas informações ou é NULL
AND SC6.D_E_L_E_T_ = ' '
LEFT JOIN SA1010 SA1
ON SA1.A1_FILIAL = SC5.C5_FILIAL -- Valida se o coluna filial tem as mesmas informações ou é NULL
AND SA1.A1_LOJA = SC5.C5_LOJACLI -- Valida se o coluna LOJA e LOJACLI tem as mesmas informações ou é NULL
AND SA1.A1_COD = SC5.C5_CLIENTE -- Valida se o coluna COD e CLIENTE tem as mesmas informações ou é NULL
AND SA1.D_E_L_E_T_ = ' '
WHERE
SC5.D_E_L_E_T_ = ' '
GROUP BY
SC5.C5_CLIENTE,
COALESCE(NULLIF(TRIM(SA1.A1_NOME), ''), 'CLIENTE NAO CADASTRADO') -- Incluir expressão garante boas práticas para PostgreSQL, Oracle, etc...
HAVING
SUM(SC6.C6_VALOR) > 3000 -- Soma e valida por valor estipulado
;