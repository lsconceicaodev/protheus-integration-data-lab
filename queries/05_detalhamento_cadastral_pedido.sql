SELECT
    SC5.C5_NUM AS PEDIDO,
    SC6.C6_ITEM AS ITEM,
    SC5.C5_CLIENTE AS CLIENTE,
    COALESCE(NULLIF(TRIM(SA1.A1_NOME), ''), 'CLIENTE NAO CADASTRADO') AS NOME_CLIENTE, /*TRIM remove espaço, 
    NULLIF converte '' em NULL, e COALESCE converte NULL em texto indicado*/
    COALESCE(NULLIF(TRIM(SA1.A1_EST), ''), '--') AS UF,
    SC6.C6_PRODUTO AS PRODUTO,
    COALESCE(NULLIF(TRIM(SB1.B1_DESC), ''), 'PRODUTO NAO CADASTRADO') AS DESCRICAO,
    COALESCE(NULLIF(TRIM(SB1.B1_UM), ''), '--') AS UNIDADE_MEDIDA,
    SC6.C6_QTDVEN AS QUANTIDADE,
    SC6.C6_PRCVEN AS PRECO_UNITARIO,
    SC6.C6_VALOR AS VALOR_TOTAL_ITEM
FROM SC5010 SC5 -- Tabela Base
INNER JOIN SC6010 SC6 /* INNER JOIN permite que o Pedido nao existe sem itens; 
traz apenas pares ativos nos dois lados */
    ON SC6.C6_FILIAL = SC5.C5_FILIAL -- Chama apenas registros da mesma filial
    AND SC6.C6_NUM = SC5.C5_NUM -- Chave de negocio que liga item ao pedido
    AND SC6.D_E_L_E_T_ = ' ' -- Filtro de exclusão lógica
LEFT JOIN SA1010 SA1 -- Mantem o pedido visivel mesmo se o cliente não estiver cadastrado.
    ON SA1.A1_FILIAL = SC5.C5_FILIAL -- Mesma filial
    AND SA1.A1_COD = SC5.C5_CLIENTE -- Código que vem do SC5
    AND SA1.A1_LOJA = SC5.C5_LOJACLI -- Evita duplicidade em caso de mais lojas
    AND SA1.D_E_L_E_T_ = ' ' -- Filtro de exclusão lógica para evitar anulação do LEFT JOIN
LEFT JOIN SB1010 SB1 -- Mantem o item visivel mesmo se o item não estiver cadastrado
    ON SB1.B1_FILIAL = SC6.C6_FILIAL -- Mesma filial
    AND SB1.B1_COD = SC6.C6_PRODUTO -- Código de produto que vem do item de pedido
    AND SB1.D_E_L_E_T_ = ' ' -- Filtro de exclusão lógica para manter apenas os cadastros ativos.
WHERE -- Filtra a tabela principal (Se estiver excluido (*) no cabeçalho de pedido, não aparece)
    SC5.D_E_L_E_T_ = ' '
ORDER BY -- Literalmente "Ordene por" ...
    SC5.C5_NUM ASC, -- número de pedido crescente (1,2,3...)
    SC6.C6_ITEM ASC; -- item crescente (1,2,3...)