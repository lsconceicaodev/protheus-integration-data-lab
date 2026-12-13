-- 1. SC5: Cabeçalho do Pedido de Venda
CREATE TABLE SC5010 (
    C5_FILIAL  VARCHAR(2)  NOT NULL,
    C5_NUM     VARCHAR(6)  NOT NULL, -- Número do Pedido
    C5_TIPO    VARCHAR(1)  DEFAULT 'N', -- N = Normal
    C5_CLIENTE VARCHAR(6)  NOT NULL, -- Código cliente
    C5_LOJACLI VARCHAR(2)  NOT NULL, -- Qual loja do cliente mediante consulta de código e filial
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
    C6_PRODUTO VARCHAR(15) NOT NULL, -- Código do produto vendido junto com C6_FILIAL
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

-- 5. SA1: Cadastro de Cliente (Cadastro/BackOffice)
CREATE TABLE SA1010 (
    R_E_C_N_O_ INTEGER PRIMARY KEY AUTOINCREMENT,
    A1_FILIAL VARCHAR(2) NOT NULL DEFAULT '01', 
    A1_COD VARCHAR(6) NOT NULL, 
    A1_LOJA VARCHAR(2) NOT NULL DEFAULT '01',
    A1_NOME VARCHAR(40) NOT NULL,
    A1_CGC VARCHAR(14) NOT NULL DEFAULT ' ', --CPF/CNPJ
    A1_EST VARCHAR(2) NOT NULL DEFAULT ' ', -- UF
    D_E_L_E_T_ VARCHAR(1) NOT NULL DEFAULT ' '    
);


-- 6. SB1: Cadastro de Produto
CREATE TABLE SB1010 (
    R_E_C_N_O_ INTEGER PRIMARY KEY AUTOINCREMENT,
    B1_FILIAL VARCHAR(2) NOT NULL DEFAULT '01', 
    B1_COD VARCHAR(15) NOT NULL, -- identificador único do produto junto com filial
    B1_DESC VARCHAR(50) NOT NULL,
    B1_TIPO VARCHAR(2) NOT NULL DEFAULT 'PA', -- ex.: 'PA' para Produto Acabado, 'SV' para Serviço
    B1_UM VARCHAR(2) NOT NULL DEFAULT 'UN', -- Ex.: un ou cx
    D_E_L_E_T_ VARCHAR(1) DEFAULT ' '
);
