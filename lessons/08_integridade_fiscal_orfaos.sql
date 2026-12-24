/* Objetivo: Na sustentação de ERP, uma falha grave ocorre quando o cabeçalho do pedido (SC5010) aponta que existe uma Nota Fiscal
emitida (C5_NOTA preenchido), mas o registro correspondente não existe ou foi excluído na tabela de Notas Fiscais (SF2010). 
Construa uma consulta que detecte exatamente esses pedidos "órfãos" de nota fiscal.

-> Conceito: Busquei com SELECT * as duas tabelas, tanto cabeçalho de pedido como de Notas Fiscais. 
Validei os campos que faltavam NF emitida (com base na coluna C5_NOTA). */

SELECT
SC5.C5_NUM AS PEDIDO,
SC5.C5_CLIENTE AS CLIENTE,
SC5.C5_NOTA AS NOTA_FISCAL,
COALESCE(NULLIF(TRIM(SF2.F2_DOC), ''), 'NOTA PENDENTE/EXCLUIDA') AS STATUS_NF
FROM SC5010 SC5
LEFT JOIN SF2010 SF2
ON SF2.F2_FILIAL = SC5.C5_FILIAL
AND SF2.F2_SERIE = SC5.C5_SERIE
AND SF2.F2_DOC = SC5.C5_NOTA
AND SF2.D_E_L_E_T_ = ' '
WHERE
SF2.F2_DOC IS NULL
AND TRIM(SC5.C5_NOTA) <> ''
AND SC5.D_E_L_E_T_ = ' ';
