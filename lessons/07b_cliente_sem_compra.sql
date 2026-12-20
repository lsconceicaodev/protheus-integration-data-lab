/* Objetivo: Validar quais clientes estão sem cadastro na tabela de pedidos.

Conceito: Cruzei as duas bases (SC5 e SA1) para localizar quais clientes estão sem cadastro mas presentes como compradores.
Essa query eu criei pra trazer a informação do cliente que estava sem cadastro com a descrição de 'Cliente não cadastrado'.
Dessa forma, a equipe de CRM consegue validar com os responsáveis por cadastro a ação necessária para ajuste (cadastrar o cliente).
Sub consulta vinda da lesson 07.
*/

SELECT
SC5.C5_CLIENTE AS COD_CLIENTE,
COALESCE(NULLIF(TRIM(SA1.A1_COD), ''), 'CLIENTE NAO CADASTRADO') AS INFO_CADASTRAL
FROM SC5010 SC5
LEFT JOIN SA1010 SA1
ON SA1.A1_FILIAL = SC5.C5_FILIAL
AND SA1.A1_LOJA = SC5.C5_LOJACLI
AND SA1.A1_COD = SC5.C5_CLIENTE
AND SA1.D_E_L_E_T_ = ' '
WHERE
SC5.D_E_L_E_T_ = ' '
AND SA1.A1_COD IS NULL
GROUP BY
SC5.C5_CLIENTE
AND SC5.C5_NOTA;