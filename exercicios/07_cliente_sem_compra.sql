/* Objetivo: O time de CRM quer descobrir quais clientes cadastrados e ativos na SA1010 nunca realizaram nenhum 
pedido ativo na SC5010 (técnica conhecida como Anti-Join).

Conceito: Aqui eu busquei pelo Anti-Join o que não tinha nenhum pedido, e percebi que não me retornava nada por duas razões: 
Primeira que não tinha nenhum cliente sem pedido
Segunda que havia sim cliente sem pedido mas estava sem cadastro
Essa query roda mas não trás resultado */

/*SELECT
COALESCE(NULLIF(TRIM(SA1.A1_COD), ''), 'CLIENTE NAO CADASTRADO') AS COD_CLIENTE,
COALESCE(NULLIF(TRIM(SA1.A1_NOME), ''), 'CLIENTE NAO CADASTRADO') AS NOME_CLIENTE
FROM SA1010 SA1
LEFT JOIN SC5010 SC5
ON SC5.C5_CLIENTE = SA1.A1_COD
AND SC5.D_E_L_E_T_ = ' '
WHERE
SA1.D_E_L_E_T_ = ' '
AND SC5.C5_NUM IS NULL
ORDER BY
SA1.A1_COD ASC;
*/

SELECT
COALESCE(NULLIF(TRIM(SA1.A1_COD), ''), 'CLIENTE NAO CADASTRADO') AS COD_CLIENTE,
COALESCE(NULLIF(TRIM(SA1.A1_NOME), ''), 'CLIENTE NAO CADASTRADO') AS NOME_CLIENTE
FROM SA1010 SA1
LEFT JOIN SC5010 SC5
ON SC5.C5_FILIAL = SA1.A1_FILIAL
AND SC5.C5_LOJACLI = SA1.A1_LOJA
AND SC5.C5_CLIENTE = SA1.A1_COD
AND SC5.D_E_L_E_T_ = ' '
WHERE
SA1.D_E_L_E_T_ = ' '
AND SC5.C5_NUM IS NULL
ORDER BY
SA1.A1_COD ASC;


/* Essa query eu criei pra trazer a informação do cliente que estava sem cadastro com a descrição de 'Cliente não cadastrado'.
Dessa forma, a equipe de CRM consegue validar com os responsáveis por cadastro a ação necessária para ajuste (cadastrar o cliente).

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