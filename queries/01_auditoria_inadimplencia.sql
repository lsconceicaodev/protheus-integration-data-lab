SELECT -- Selecionando as colunas/valores da tabela (SC5 e SC6).
    SC5.C5_FILIAL AS FILIAL,
    SC5.C5_NUM AS PEDIDO,
    SC5.C5_CLIENTE AS CLIENTE,
    SC5.C5_EMISSAO AS EMISSÃO,
    SC6.C6_PRODUTO AS PRODUTO,
    SC6.C6_QTDVEN AS QT_VENDIDA,
    SC6.C6_VALOR AS VALOR
    FROM SC5010 SC5 -- Atribuição de nome da tabela para apelido. Mais fácil de mencionar.
    INNER JOIN SC6010 SC6 -- Atribuição de nome da tabela para apelido. Mais fácil de mencionar.
    ON SC6.C6_FILIAL = SC5.C5_FILIAL --INNER JOIN unindo uma coluna de duas tabelas.
    AND SC6.C6_NUM = SC5.C5_NUM --INNER JOIN unindo uma coluna de duas tabelas.
    AND SC6.D_E_L_E_T_ = ' ' -- Confirmando que a query não trará elementos logicamente excluidos.
    WHERE
    SC5.D_E_L_E_T_ = ' ' -- Confirmando que a query não trará elementos logicamente excluidos.
    AND SC5.C5_CLIENTE = 'C00001' -- Parametro para pesquisar apenas do cliente C00001.
    ORDER BY SC5.C5_NUM ASC; -- Ordena a consulta por número de pedido em ordem crescente.