-- Inserindo Pedidos (SC5)
INSERT INTO SC5010 VALUES ('01', '000101', 'N', 'C00001', '01', '20261101', '000005001', '1  ', ' ', 1);
INSERT INTO SC5010 VALUES ('01', '000102', 'N', 'C00002', '01', '20261105', '000005002', '1  ', ' ', 2);
INSERT INTO SC5010 VALUES ('01', '000103', 'N', 'C00001', '01', '20261110', '         ', '   ', ' ', 3);
INSERT INTO SC5010 VALUES ('01', '000104', 'N', 'C00003', '01', '20261111', '         ', '   ', '*', 4); -- Deletado
INSERT INTO SC5010 VALUES ('01', '000104', 'N', 'C00003', '01', '20261213', ' ', ' ', ' ', 5);
-- Inserindo Itens dos Pedidos (SC6)
INSERT INTO SC6010 VALUES ('01', '01', '000101', 'PROD-SRV-01', 2, 1500.00, 3000.00, '000005001', ' ', 1);
INSERT INTO SC6010 VALUES ('01', '02', '000101', 'PROD-LIC-02', 1,  500.00,  500.00, '000005001', ' ', 2);
INSERT INTO SC6010 VALUES ('01', '01', '000102', 'PROD-API-05', 1, 4200.00, 4200.00, '000005002', ' ', 3);
INSERT INTO SC6010 VALUES ('01', '01', '000103', 'PROD-SUP-09', 5,  300.00, 1500.00, '         ', ' ', 4);
INSERT INTO SC6010 VALUES ('01', '01', '000104', 'PROD-ERR-99', 1,  100.00,  100.00, '         ', '*', 5);
INSERT INTO SC6010 VALUES ('01', '01', '000104', 'PROD-ERR-99', 1, 950.00, 950.00, ' ', ' ', 6);

-- Inserindo Notas Fiscais Geradas (SF2)
INSERT INTO SF2010 VALUES ('01', '000005001', '1  ', 'C00001', '01', '20261102', 3500.00, ' ', 1);
INSERT INTO SF2010 VALUES ('01', '000005002', '1  ', 'C00002', '01', '20261106', 4200.00, ' ', 2);

-- Inserindo Títulos no Contas a Receber (SE1)
-- Título 1: Baixado (Pago em 20261110, Saldo 0)
INSERT INTO SE1010 VALUES ('01', '1  ', '000005001', '01', 'NF ', 'C00001', '01', '20261102', '20261115', '20261110', 3500.00, 0.00, ' ', 1);
-- Título 2: Em Aberto (Data de baixa vazia, Saldo 4200)
INSERT INTO SE1010 VALUES ('01', '1  ', '000005002', '01', 'NF ', 'C00002', '01', '20261106', '20261120', '        ', 4200.00, 4200.00, ' ', 2);
INSERT INTO SE1010 VALUES ('01', '1  ', '000005003', '01', 'NF ', 'C00003', '01', '20261010', '20261010', '        ', 1850.00, 1850.00, ' ', 3);
-- Inserindo Produtos Cadastrados (SB1010) - Colunas explicitas para facilitar visualização e mantendo autoincrement no INSERT INTO
INSERT INTO SB1010 (B1_FILIAL, B1_COD, B1_DESC, B1_TIPO, B1_UM, D_E_L_E_T_) VALUES
('01', 'PROD-SRV-01', 'SERVICO DE IMPLANTACAO ERP', 'SV', 'HR', ' '),
('01', 'PROD-LIC-02', 'LICENCA DE USO MENSAL',      'SV', 'UN', ' '),
('01', 'PROD-API-05', 'MODULO INTEGRACAO REST API', 'PA', 'UN', ' '),
('01', 'PROD-SUP-09', 'SUPORTE TECNICO DEDICADO',   'SV', 'HR', ' ');
-- Inserindo Clientes Cadastrados (SA1010) - Colunas explicitas para facilitar visualização e mantendo autoincrement no INSERT INTO
INSERT INTO SA1010 (A1_FILIAL, A1_COD, A1_LOJA, A1_NOME, A1_CGC, A1_EST, D_E_L_E_T_) VALUES
('01', 'C00001', '01', 'TECH SOLUTIONS LTDA',    '12345678000199', 'SP', ' '),
('01', 'C00002', '01', 'COMERCIAL PAULISTA S/A', '98765432000155', 'RJ', ' ');