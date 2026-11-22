SELECT 
    E1_CLIENTE,
    E1_NUM,
    E1_VENCTO,
    E1_SALDO
FROM SE1010
WHERE D_E_L_E_T_ = ' '
AND E1_SALDO > 0
AND E1_VENCTO < '20261120'
ORDER BY E1_VENCTO ASC;

-- DIGITAR COMANDO NO TERMINAL - sqlite3 -header -column protheus_lab.db
-- SE NÃO FOR DIRETO, POPULAR NOVAMENTE O protheus_lab.db com o prompt sqlite3 protheus_lab.db < schema_protheus.sql
