# Dicionário de Dados e Regras de Negócio — Laboratório Protheus

Este documento registra as convenções estruturais e os relacionamentos simulados neste laboratório de estudos sobre o ERP TOTVS Protheus.

## 1. Convenções Padrão do ERP
* **Nomenclatura de Tabelas (`XXX010`):** Os 3 primeiros caracteres identificam a entidade (`SC5`, `SC6`, `SF2`, `SE1`), seguidos pelo grupo de empresa (`01`) e controle de compartilhamento (`0`).
* **Prefixo de Campos (`XX_`):** Cada tabela utiliza as duas últimas letras do seu alias como prefixo de coluna (ex.: `SC5` $\rightarrow$ `C5_NUM`, `SE1` $\rightarrow$ `E1_SALDO`).
* **Exclusão Lógica (`D_E_L_E_T_`):** Na coluna D_E_L_E_T_ fica vazio se não houver exclusão, mas para os itens que não estão ativos (excluidos) fica o *.
Isso se chama exclusão lógica e isso é diferente da gestão de banco de dados convencional porque você não lida com exclusão física para evitar perda de dados caso seja necessário reintegra-los a consulta.
Esquecer esse filtro no ON de um LEFT JOIN faz com que a base inteira apareça na consulta, prejudicando o desempenho lógico e poluindo a consulta.
* **Formato de Datas:** Armazenadas como texto no padrão `AAAAMMDD` (`VARCHAR(8)`).

## 2. Mapeamento das Tabelas Utilizadas

| Tabela | Descrição | Chave Primária Lógica | Campos Principais no Lab |
| :--- | :--- | :--- | :--- |
| **SC5010** | Cabeçalho de Pedidos de Venda | `C5_FILIAL + C5_NUM` | `C5_CLIENTE`, `C5_EMISSAO`, `C5_NOTA`, `C5_SERIE` |
| **SC6010** | Itens dos Pedidos de Venda | `C6_FILIAL + C6_NUM + C6_ITEM` | `C6_PRODUTO`, `C6_QTDVEN`, `C6_PRCVEN`, `C6_VALOR` |
| **SF2010** | Cabeçalho das Notas Fiscais de Saída | `F2_FILIAL + F2_DOC + F2_SERIE` | `F2_CLIENTE`, `F2_EMISSAO`, `F2_VALBRUT` |
| **SE1010** | Contas a Receber (Títulos Financeiros) | `E1_FILIAL + E1_PREFIXO + E1_NUM` | `E1_EMISSAO`, `E1_VENCTO`, `E1_VALOR`, `E1_SALDO` |
| **SA1010** | Clientes (Cadastro/BackOffice) | `A1_FILIAL + A1_COD + A1_LOJA` | `A1_FILIAL`, `A1_COD`, `A1_LOJA`, `A1_CGC`, `A1_NOME` e `A1_EST` |
| **SB1010** | Produtos/Itens (Cadastro/BackOffice) | `B1_FILIAL + B1_COD` | `B1_FILIAL`, `B1_TIPO`, `B1_DESC` E `B1_UM`|

## 3. Relacionamentos (Joins)
* **Pedido -> Itens (`SC5010` -> `SC6010`):** `C5_FILIAL = C6_FILIAL` e `C5_NUM = C6_NUM`.
* **Pedido -> Nota Fiscal (`SC5010` -> `SF2010`):** `C5_FILIAL = F2_FILIAL`, `C5_NOTA = F2_DOC` e `C5_SERIE = F2_SERIE`.
* **Nota Fiscal -> Contas a Receber (`SF2010` -> `SE1010`):** `F2_SERIE = E1_PREFIXO`, `F2_DOC = E1_NUM` e `F2_FILIAL = E1_FILIAL`.
* **Cadastro de Clientes -> Pedido (`SA1010` -> `SC5010`):** `A1_COD = C5_CLIENTE`, `A1_FILIAL = C5_FILIAL` e `A1_LOJA = C5_LOJACLI`.
* **Cadastro de Itens -> Itens Pedido (`SB1010` -> `SC6010`):** `B1_COD = C6_PRODUTO` e `B1_FILIAL = C6_FILIAL`.
* **Regra de Ativos:** Em todos os relacionamentos, aplicar `D_E_L_E_T_ = ' '` (na tabela do `FROM` via `WHERE` e nas tabelas de `LEFT JOIN` dentro do `ON`).