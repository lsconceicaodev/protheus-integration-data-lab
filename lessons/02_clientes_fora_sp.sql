/* Objetivo: A equipe regional quer consultar todos os clientes ativos que não pertencem ao estado de São Paulo (SP), exibindo código, loja, nome e UF.

Conceito: Extração dos dados com exceção dos que tem UF SP, apresentando colunas de Código, Loja, Nome e UF. */

SELECT
    SA1.A1_COD AS CODIGO,
    SA1.A1_LOJA AS LOJA,
    SA1.A1_NOME AS NOME,
    SA1.A1_EST AS UF
FROM 
    SA1010 SA1 -- Tabela de clientes
WHERE
    SA1.A1_EST != 'SP' -- uso de operador de negação !=
    AND SA1.D_E_L_E_T_ = ' '
ORDER BY
    SA1.A1_COD ASC;