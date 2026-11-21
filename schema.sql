CREATE TABLE SB1 (
  B1_COD TEXT PRIMARY KEY,
  B1_DESC TEXT,
  B1_TIPO TEXT,
  B1_UM TEXT,
  D_E_L_E_T_ TEXT DEFAULT ' '
  );

INSERT INTO SB1 VALUES (
  ('001', 'Teclado USB', 'PA', 'UN', ' '),
  ('002', 'Mouse USB', 'PA', 'UN', ' '),
  ('003', 'Monitor 24', 'PA', 'UN', ' '),
  ('004', 'Cabo HDMI', 'PA', 'UN', ' '),
  ('005', 'Headset', 'PA', 'UN', ' ');

SELECT
  B1_COD,
  B1_DESC,
  B1_TIPO
FROM SB1
WHERE D_E_L_E_T_ = ' '
ORDER BY = B1_DESC;

SELECT
  B1_COD,
  B1_DESC,
  B1_TIPO
FROM SB1
WHERE D_E_L_E_T = ' ' 
  AND B1_COD = '001'
ORDER BY = B1_DESC;

SELECT
  B1_COD,
  B1_DESC,
  B1_TIPO
FROM SB1
WHERE D_E_L_E_T = ' '
AND B1_DESC LIKE '%USB&'
ORDER BY = B1_COD;
