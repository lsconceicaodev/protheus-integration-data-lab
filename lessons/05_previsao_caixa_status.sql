/* Objetivo: O departamento financeiro pediu um relatório de todos os títulos ativos no Contas a Receber, mostrando o número do título, 
o nome do cliente (ou aviso de não cadastrado), o valor original, o saldo aberto e uma coluna calculada indicando se o título está 
'BAIXADO PARCIALMENTE', 'QUITADO' ou 'ABERTO INTEGRAL'.

Conceito: Seleção de colunas para trazer as entidades solicitadas, CASE WHEN para condicionar a consulta com descrição e 
LEFT JOIN para trazer das duas bases a mesma filial, código e loja.*/

SELECT
    SE1.E1_FILIAL AS FILIAL,
    SE1.E1_NUM AS NOTA_FISCAL,
    COALESCE(NULLIF(TRIM(SA1.A1_NOME), ''), 'NAO CADASTRADO') AS NOME_CLIENTE,
    SE1.E1_VALOR AS VALOR_ORIGINAL,
    SE1.E1_SALDO AS SALDO_ABERTO,
CASE
    WHEN SE1.E1_SALDO > 0 AND SE1.E1_SALDO < SE1.E1_VALOR THEN 'BAIXADO PARCIALMENTE'
    WHEN SE1.E1_SALDO = 0 THEN 'QUITADO'
    ELSE 'ABERTO INTEGRAL'
    END AS STATUS_FINANCEIRO
FROM SE1010 SE1
LEFT JOIN SA1010 SA1
    ON SA1.A1_FILIAL = SE1.E1_FILIAL
    AND SA1.A1_COD = SE1.E1_CLIENTE
    AND SA1.A1_LOJA = SE1.E1_LOJA
    AND SA1.D_E_L_E_T_ = ' '
WHERE
    SE1.D_E_L_E_T_ = ' '
ORDER BY
    SE1.E1_NUM ASC;