/* Objetivo: O time comercial precisa listar apenas os itens cadastrados como Serviço (B1_TIPO = 'SV') que estejam ativos, 
exibindo código e descrição em ordem alfabética pela descrição.

Conceito: Listar somente itens de 'Serviço' (SV) ativos. 
O pedido exige colunas de Código, Descrição e Serviço; colocados em ordem alfabetica pela descrição. */

SELECT
    SB1.B1_COD AS CODIGO,
    SB1.B1_DESC AS DESCRICAO,
    SB1.B1_TIPO AS SERVICO
FROM 
    SB1010 SB1 -- Tabela de produtos
WHERE
    SB1.B1_TIPO = 'SV' -- Condição do filtro
    AND SB1.D_E_L_E_T_ = ' '
ORDER BY
SB1.B1_DESC ASC;