# Protheus Integration Data Lab

Laboratório prático de estudos voltado à modelagem relacional, consultas analíticas SQL e fluxo de integração comercial, fiscal e financeira do **ERP TOTVS Protheus**, simulado em **SQLite**.

## Objetivo do Projeto
Como estudante de Análise e Desenvolvimento de Sistemas (UniFatecie) com experiência prévia em suporte operacional e consultas SQL, criei este laboratório para praticar na prática:
* A leitura e o relacionamento entre tabelas reais do dicionário de dados do Protheus (`SC5010`, `SC6010`, `SF2010`, `SE1010`, `SA1010` e `SB1010`).
* O tratamento de regras específicas do ERP, como exclusão lógica (`D_E_L_E_T_`), chaves compostas multi-filial e higienização de campos vazios (`COALESCE` / `NULLIF` / `TRIM`).
* A estruturação de consultas consolidadas prontas para consumo por APIs ou sistemas externos.
* A documentação de fluxos e regras de negócio para fixação teórica e validação de processos ERP.

## Estrutura do Repositório
* `database/`: Scripts DDL (`01_schema_protheus.sql`) e DML (`02_seed_dados.sql`) para criação e carga do banco.
* `queries/`: Consultas SQL evoluindo por etapas (inadimplência, itens de pedido, faturamento consolidado, rastreabilidade ponta a ponta e detalhamento cadastral).
* `doc/`: Dicionário de dados e mapeamento de chaves entre módulos.
* `lessons/`: Bateria de 8 exercícios práticos do básico ao intermediário (filtros, agregações, `HAVING`, `CASE WHEN` e *Anti-Join*) para fixação de SQL aplicado ao Protheus.

## Como Executar Localmente
Com o `sqlite3` instalado no terminal, execute os comandos abaixo na raiz do projeto para gerar o banco e rodar a consulta final:

```bash
# 1. Criar as tabelas e popular os dados de teste
sqlite3 protheus_lab.db < database/01_schema_protheus.sql
sqlite3 protheus_lab.db < database/02_seed_dados.sql

# 2. Executar a consulta da queries/
sqlite3 --header --column protheus_lab.db < queries/04_rastreabilidade_ponta_a_ponta.sql

# 3. Executar a consulta da lessons/
sqlite3 --header --column protheus_lab.db < lessons/08_integridade_fiscal_orfaos.sql
