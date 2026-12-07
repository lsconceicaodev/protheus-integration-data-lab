/*
SELECT -- Seleciona colunas da tabela mencionada no FROM
    E1_CLIENTE,
    E1_NUM,
    E1_VENCTO,
    E1_SALDO
FROM SE1010 -- Tabela de consulta
WHERE D_E_L_E_T_ = ' ' -- Confirmando que a query não trará elementos logicamente excluidos
AND E1_SALDO > 0 -- Se o saldo foi maior que 0, o cliente possui débitos
AND E1_VENCTO < '20261120' -- Se o vencimento for menor que 2026/11/20, o cliente possui atraso
ORDER BY E1_VENCTO ASC; -- Ordena a consulta por vencimento em ordem crescente
*/

-- DIGITAR COMANDO NO TERMINAL - sqlite3 -header -column protheus_lab.db
-- SE NÃO FOR DIRETO, POPULAR NOVAMENTE O protheus_lab.db com o prompt sqlite3 protheus_lab.db < schema_protheus.sql

/*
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
*/

/*
SELECT -- Mostrando Pedidos Prontos/Pendentes de três tabelas (SC5, SC6 E SF2)
    SC5.C5_NUM AS N_PEDIDO,
    SC5.C5_CLIENTE AS CLIENTE,
    SC5.C5_EMISSAO AS EMISSAO,
    SUM(SC6.C6_VALOR) AS TOTAL_PEDIDO,
    SF2.F2_DOC AS NOTA_FISCAL
FROM SC5010 SC5
INNER JOIN SC6010 SC6
    ON SC6.C6_FILIAL = SC5.C5_FILIAL
    AND SC6.C6_NUM = SC5.C5_NUM
    AND SC6.D_E_L_E_T_ = ' '
LEFT JOIN SF2010 SF2
    ON SF2.F2_FILIAL = SC5.C5_FILIAL
    AND SF2.F2_DOC = SC5.C5_NOTA
    AND SF2.F2_SERIE = SC5.C5_SERIE
    AND SF2.D_E_L_E_T_ = ' '
WHERE 
    SC5.D_E_L_E_T_ = ' '
GROUP BY
    SC5.C5_NUM,
    SC5.C5_CLIENTE,
    SC5.C5_EMISSAO,
    SF2.F2_DOC
ORDER BY 
    SC5.C5_NUM ASC;
*/

/*
SELECT -- Mostrando pedidos faturados e não faturados vindo de 3 tabelas (SC5, SC6 e SF2)
    SC5.C5_NUM AS PEDIDO,
    SC5.C5_EMISSAO AS DATA_EMISSAO,
    SUM(SC6.C6_VALOR) AS VALOR,
    COALESCE(NULLIF(TRIM(SF2.F2_DOC), ''),'PENDENTE') AS NOTA_FISCAL -- Mostra como PENDENTE ao inves de deixar campo vazio na consulta
FROM SC5010 SC5
INNER JOIN SC6010 SC6
    ON SC6.C6_FILIAL = SC5.C5_FILIAL
    AND SC6.C6_NUM = SC5.C5_NUM
    AND SC6.D_E_L_E_T_ = ' '
LEFT JOIN SF2010 SF2
    ON SF2.F2_FILIAL = SC5.C5_FILIAL
    AND SF2.F2_DOC = SC5.C5_NOTA
    AND SF2.F2_SERIE = SC5.C5_SERIE
    AND SF2.D_E_L_E_T_ = ' '
WHERE SC5.D_E_L_E_T_ = ' '
GROUP BY
    SC5.C5_NUM,
    SC5.C5_EMISSAO,
    SF2.F2_DOC
ORDER BY SC5.C5_NUM ASC;
*/

SELECT
    SC5.C5_NUM AS PEDIDO,
    SC5.C5_CLIENTE AS CLIENTE,
    SC5.C5_EMISSAO AS DATA,
    SUM(SC6.C6_VALOR) AS VALOR,
    COALESCE(NULLIF(TRIM(SF2.F2_DOC), ''), 'PENDENTE') AS NOTA_FISCAL,
    COALESCE(NULLIF(TRIM(SE1.E1_VENCTO), ''), 'PENDENTE') AS VENCIMENTO_REAL,
    COALESCE(SE1.E1_SALDO, 0) AS SALDO_ABERTO,
CASE
    WHEN SF2.F2_DOC IS NULL THEN 'AGUARDANDO FATURAMENTO'
    WHEN SE1.E1_SALDO = 0 THEN 'QUITADO'
    ELSE 'EM ABERTO'
    END AS STATUS_FINANCEIRO
FROM SC5010 SC5
INNER JOIN SC6010 SC6
    ON SC6.C6_FILIAL = SC5.C5_FILIAL
    AND SC6.C6_NUM = SC5.C5_NUM
    AND SC6.D_E_L_E_T_= ' '
LEFT JOIN SF2010 SF2
    ON SF2.F2_FILIAL = SC5.C5_FILIAL
    AND SF2.F2_DOC = SC5.C5_NOTA
    AND SF2.F2_SERIE = SC5.C5_SERIE
    AND SF2.D_E_L_E_T_ = ' '
LEFT JOIN SE1010 SE1
    ON SE1.E1_FILIAL = SF2.F2_FILIAL
    AND SE1.E1_PREFIXO = SF2.F2_SERIE
    AND SE1.E1_NUM = SF2.F2_DOC
    AND SE1.D_E_L_E_T_ = ' '
    WHERE SC5.D_E_L_E_T_ = ' '
GROUP BY
    SC5.C5_NUM,
    SC5.C5_CLIENTE,
    SC5.C5_EMISSAO,
    SF2.F2_DOC,
    SE1.E1_SALDO,
    SE1.E1_VENCTO
ORDER BY SC5.C5_NUM ASC;

