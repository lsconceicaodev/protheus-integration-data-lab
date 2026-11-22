-- 1. SC5: Cabeçalho do Pedido de Venda
CREATE TABLE SC5010 (
    C5_FILIAL  VARCHAR(2)  NOT NULL,
    C5_NUM     VARCHAR(6)  NOT NULL, -- Número do Pedido
    C5_TIPO    VARCHAR(1)  DEFAULT 'N', -- N = Normal
    C5_CLIENTE VARCHAR(6)  NOT NULL,
    C5_LOJACLI VARCHAR(2)  NOT NULL,
    C5_EMISSAO VARCHAR(8)  NOT NULL, -- Formato Protheus: AAAAMMDD
    C5_NOTA    VARCHAR(9)  DEFAULT ' ', -- Preenchido após faturamento
    C5_SERIE   VARCHAR(3)  DEFAULT ' ',
    D_E_L_E_T_ VARCHAR(1)  DEFAULT ' ', -- ' ' = Ativo | '*' = Deletado
    R_E_C_N_O_ INTEGER     PRIMARY KEY
);

-- 2. SC6: Itens do Pedido de Venda
CREATE TABLE SC6010 (
    C6_FILIAL  VARCHAR(2)  NOT NULL,
    C6_ITEM    VARCHAR(2)  NOT NULL,
    C6_NUM     VARCHAR(6)  NOT NULL, -- Chave estrangeira lógica para C5_NUM
    C6_PRODUTO VARCHAR(15) NOT NULL,
    C6_QTDVEN  DECIMAL(12,2) NOT NULL,
    C6_PRCVEN  DECIMAL(12,2) NOT NULL,
    C6_VALOR   DECIMAL(12,2) NOT NULL,
    C6_NOTA    VARCHAR(9)  DEFAULT ' ',
    D_E_L_E_T_ VARCHAR(1)  DEFAULT ' ',
    R_E_C_N_O_ INTEGER     PRIMARY KEY
);

-- 3. SF2: Cabeçalho de Notas Fiscais de Saída (Faturamento)
CREATE TABLE SF2010 (
    F2_FILIAL  VARCHAR(2)  NOT NULL,
    F2_DOC     VARCHAR(9)  NOT NULL, -- Número da NF-e
    F2_SERIE   VARCHAR(3)  NOT NULL,
    F2_CLIENTE VARCHAR(6)  NOT NULL,
    F2_LOJA    VARCHAR(2)  NOT NULL,
    F2_EMISSAO VARCHAR(8)  NOT NULL,
    F2_VALBRUT DECIMAL(12,2) NOT NULL,
    D_E_L_E_T_ VARCHAR(1)  DEFAULT ' ',
    R_E_C_N_O_ INTEGER     PRIMARY KEY
);

-- 4. SE1: Contas a Receber (Financeiro)
CREATE TABLE SE1010 (
    E1_FILIAL  VARCHAR(2)  NOT NULL,
    E1_PREFIXO VARCHAR(3)  NOT NULL, -- Geralmente igual à Série da NF
    E1_NUM     VARCHAR(9)  NOT NULL, -- Geralmente igual ao Número da NF
    E1_PARCELA VARCHAR(2)  DEFAULT ' ',
    E1_TIPO    VARCHAR(3)  DEFAULT 'NF ',
    E1_CLIENTE VARCHAR(6)  NOT NULL,
    E1_LOJA    VARCHAR(2)  NOT NULL,
    E1_EMISSAO VARCHAR(8)  NOT NULL,
    E1_VENCTO  VARCHAR(8)  NOT NULL,
    E1_BAIXA   VARCHAR(8)  DEFAULT ' ', -- Data do pagamento (em branco = em aberto)
    E1_VALOR   DECIMAL(12,2) NOT NULL,
    E1_SALDO   DECIMAL(12,2) NOT NULL, -- 0.00 quando baixado totalmente
    D_E_L_E_T_ VARCHAR(1)  DEFAULT ' ',
    R_E_C_N_O_ INTEGER     PRIMARY KEY
);



-- Inserindo Pedidos (SC5)
INSERT INTO SC5010 VALUES ('01', '000101', 'N', 'C00001', '01', '20261101', '000005001', '1  ', ' ', 1);
INSERT INTO SC5010 VALUES ('01', '000102', 'N', 'C00002', '01', '20261105', '000005002', '1  ', ' ', 2);
INSERT INTO SC5010 VALUES ('01', '000103', 'N', 'C00001', '01', '20261110', '         ', '   ', ' ', 3);
INSERT INTO SC5010 VALUES ('01', '000104', 'N', 'C00003', '01', '20261111', '         ', '   ', '*', 4); -- Deletado

-- Inserindo Itens dos Pedidos (SC6)
INSERT INTO SC6010 VALUES ('01', '01', '000101', 'PROD-SRV-01', 2, 1500.00, 3000.00, '000005001', ' ', 1);
INSERT INTO SC6010 VALUES ('01', '02', '000101', 'PROD-LIC-02', 1,  500.00,  500.00, '000005001', ' ', 2);
INSERT INTO SC6010 VALUES ('01', '01', '000102', 'PROD-API-05', 1, 4200.00, 4200.00, '000005002', ' ', 3);
INSERT INTO SC6010 VALUES ('01', '01', '000103', 'PROD-SUP-09', 5,  300.00, 1500.00, '         ', ' ', 4);
INSERT INTO SC6010 VALUES ('01', '01', '000104', 'PROD-ERR-99', 1,  100.00,  100.00, '         ', '*', 5);

-- Inserindo Notas Fiscais Geradas (SF2)
INSERT INTO SF2010 VALUES ('01', '000005001', '1  ', 'C00001', '01', '20261102', 3500.00, ' ', 1);
INSERT INTO SF2010 VALUES ('01', '000005002', '1  ', 'C00002', '01', '20261106', 4200.00, ' ', 2);

-- Inserindo Títulos no Contas a Receber (SE1)
-- Título 1: Baixado (Pago em 20261110, Saldo 0)
INSERT INTO SE1010 VALUES ('01', '1  ', '000005001', '01', 'NF ', 'C00001', '01', '20261102', '20261115', '20261110', 3500.00, 0.00, ' ', 1);
-- Título 2: Em Aberto (Data de baixa vazia, Saldo 4200)
INSERT INTO SE1010 VALUES ('01', '1  ', '000005002', '01', 'NF ', 'C00002', '01', '20261106', '20261120', '        ', 4200.00, 4200.00, ' ', 2);


/* SELECT 
    SC5.C5_FILIAL  AS filial,
    SC5.C5_NUM     AS pedido_venda,
    SC5.C5_CLIENTE AS cliente,
    SC5.C5_EMISSAO AS data_pedido,
    SUM(SC6.C6_VALOR) AS valor_total_pedido,
    COALESCE(NULLIF(TRIM(SF2.F2_DOC), ''), 'PENDENTE') AS nota_fiscal,
    CASE 
        WHEN SE1.E1_NUM IS NULL THEN 'AGUARDANDO FATURAMENTO'
        WHEN SE1.E1_SALDO = 0 AND TRIM(SE1.E1_BAIXA) <> '' THEN 'BAIXADO / PAGO'
        ELSE 'TITULO EM ABERTO'
    END AS status_financeiro,
    SE1.E1_VENCTO  AS vencimento,
    SE1.E1_BAIXA   AS data_baixa,
    COALESCE(SE1.E1_SALDO, 0) AS saldo_a_receber
FROM SC5010 SC5
INNER JOIN SC6010 SC6 
    ON  SC6.C6_FILIAL  = SC5.C5_FILIAL 
    AND SC6.C6_NUM     = SC5.C5_NUM 
    AND SC6.D_E_L_E_T_ = ' '
LEFT JOIN SF2010 SF2 
    ON  SF2.F2_FILIAL  = SC5.C5_FILIAL 
    AND SF2.F2_DOC     = SC5.C5_NOTA 
    AND SF2.F2_SERIE   = SC5.C5_SERIE 
    AND SF2.D_E_L_E_T_ = ' '
LEFT JOIN SE1010 SE1 
    ON  SE1.E1_FILIAL  = SF2.F2_FILIAL 
    AND SE1.E1_PREFIXO = SF2.F2_SERIE 
    AND SE1.E1_NUM     = SF2.F2_DOC 
    AND SE1.D_E_L_E_T_ = ' '
WHERE 
    SC5.D_E_L_E_T_ = ' '
GROUP BY 
    SC5.C5_FILIAL, SC5.C5_NUM, SC5.C5_CLIENTE, SC5.C5_EMISSAO,
    SF2.F2_DOC, SE1.E1_NUM, SE1.E1_SALDO, SE1.E1_BAIXA, SE1.E1_VENCTO
ORDER BY 
    SC5.C5_NUM;
*/

SELECT 
    E1_CLIENTE,
    E1_NUM,
    E1_VENCTO,
    E1_SALDO
FROM SE1010
WHERE D_E_L_E_T_ = ' '
AND E1_SALDO > 0
AND E1_VENCTO < '20261120'
ORDER BY E1_VENCTO ASC '20261120' ;

-- DIGITAR COMANDO NO TERMINAL - sqlite3 -header -column protheus_lab.db
-- SE NÃO FOR DIRETO, POPULAR NOVAMENTE O protheus_lab.db com o prompt sqlite3 protheus_lab.db < schema_protheus.sql
