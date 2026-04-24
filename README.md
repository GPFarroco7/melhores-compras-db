# Melhores Compras — Banco de Dados & Análise de Dados

> **FIAP** · Projeto acadêmico contínuo · 2025

[![Oracle](https://img.shields.io/badge/Oracle-DB-F80000?style=flat&logo=oracle&logoColor=white)](https://oracle.com)
[![Python](https://img.shields.io/badge/Python-3.x-3776AB?style=flat&logo=python&logoColor=white)](https://python.org)
[![PL/SQL](https://img.shields.io/badge/PL%2FSQL-Oracle-F80000?style=flat)](https://oracle.com)

---

## 📌 Sobre o Projeto

A **Melhores Compras** é um e-commerce fictício utilizado como case central ao longo do 1º ano do curso de Ciência de Dados da FIAP. O projeto é desenvolvido de forma incremental fase a fase, aplicando na prática os conteúdos de cada disciplina — desde modelagem de banco de dados relacional até análise estatística e PL/SQL avançado.

O sistema simula uma plataforma real de comércio eletrônico com módulos de clientes, produtos, funcionários, SAC (Serviço de Atendimento ao Cliente) e um **SGV (Sistema de Gerenciamento de Vídeos)** de produtos.

---

## 🗂️ Evolução por Fase

| Fase | Disciplina | Entregável |
|---|---|---|
| **Fase 1** | Banco de Dados Relacional | Modelagem lógica e física (MER) + DDL completo |
| **Fase 2** | SQL | DML (inserções, updates, deletes) + DQL (queries analíticas com JOINs) + dados de exemplo em JSON |
| **Fase 3** | PL/SQL | Bloco anônimo com cursor + query analítica de chamados por categoria |
| **Fase 4** | Probabilidade & Estatística + PL/SQL Avançado | Análise de frequência do SAC em Python + stored procedure de carga ETL |

---

## 🗄️ Modelagem de Dados

O banco foi projetado no **Oracle Data Modeler** com modelagem lógica e física completas, cobrindo as seguintes entidades principais:

- `MC_CLIENTE` / `MC_CLI_FISICA` / `MC_CLI_JURIDICA` — clientes PF e PJ
- `MC_FUNCIONARIO` / `MC_DEPTO` — equipe e departamentos
- `MC_PRODUTO` / `MC_CATEGORIA_PROD` — catálogo de produtos
- `MC_END_CLI` / `MC_END_FUNC` / `MC_LOGRADOURO` / `MC_BAIRRO` / `MC_CIDADE` / `MC_ESTADO` — endereçamento completo
- `MC_SGV_SAC` — tickets de atendimento ao cliente
- `MC_SGV_VID_PROD` / `MC_SGV_VISU_VID` / `MC_SGV_CAT_VIDEO` — sistema de gerenciamento de vídeos de produtos

Os diagramas completos estão nos arquivos `mer_logico.pdf` e `mer_fisico.pdf`.

---

## 📁 Arquivos do Repositório

| Arquivo | Fase | Descrição |
|---|---|---|
| `mer_logico.pdf` | Fase 1 | Diagrama do modelo lógico (Oracle Data Modeler) |
| `mer_fisico.pdf` | Fase 1 | Diagrama do modelo físico com tipos, constraints e índices |
| `ddl_criacao_tabelas.sql` | Fase 1 | Criação completa de tabelas, PKs, FKs, UKs, CKs e índices |
| `dml_insercao_atualizacao.sql` | Fase 2 | INSERT, UPDATE, DELETE com documentação de erros de integridade |
| `dql_consultas_analiticas.sql` | Fase 2 | Queries com JOINs, funções de data, agrupamentos e subqueries |
| `produtos_exemplo.json` | Fase 2 | Dados de exemplo de produtos com valores e ICMS |
| `plsql_bloco_anonimo_sac.sql` | Fase 3 | Cursor explícito, CASE, cálculo de lucro e carga em tabela de destino |
| `dql_chamados_por_categoria.sql` | Fase 3 | Query analítica de volume de chamados SAC por categoria de produto |
| `analise_frequencia_sac.py` | Fase 4 | Distribuição de frequência absoluta e probabilidade das ocorrências do SAC |
| `plsql_procedure_carga_sac.sql` | Fase 4 | Stored procedure completa de ETL: leitura, transformação e carga do SAC |

---

## 🔬 Destaques Técnicos

### Fase 1 — DDL com integridade completa
Criação de 15+ tabelas com constraints encadeadas: `CHECK` para validação de status (`ST_PRODUTO IN ('A','I')`), `UNIQUE` em campos de login e CPF, e `FOREIGN KEY` respeitando integridade referencial em toda a hierarquia do modelo.

### Fase 2 — DML com tratamento de erros documentado
Os comandos DML registram os erros de constraint violada de forma explicativa — a tentativa de cadastro com `NM_LOGIN` duplicado gerando `ORA-00001`, e a exclusão de estado com registros filhos gerando `ORA-02292`.

```sql
-- Clientes PF com idade e dia da semana calculados dinamicamente
SELECT
    C.NM_CLIENTE,
    TO_CHAR(F.DT_NASCIMENTO, 'DD-MM-YYYY') AS DT_NASCIMENTO,
    TO_CHAR(F.DT_NASCIMENTO, 'Day')        AS DIA_SEMANA,
    TRUNC(MONTHS_BETWEEN(SYSDATE, F.DT_NASCIMENTO) / 12) AS ANOS_DE_VIDA
FROM MC_CLIENTE C
JOIN MC_CLI_FISICA F ON C.NR_CLIENTE = F.NR_CLIENTE;
```

### Fase 3 — PL/SQL com cursor explícito
Bloco anônimo percorrendo os registros do SAC via cursor, classificando o tipo de ocorrência com `CASE`, calculando lucro unitário e inserindo dados transformados na tabela `MC_SGV_OCORRENCIA_SAC`.

### Fase 4 — Análise estatística em Python
```python
# Frequência absoluta e distribuição de probabilidade das ocorrências diárias
ocorrencias_dia = df['data_ocorrencia'].value_counts().sort_index()
frequencia_relativa = ocorrencias_dia.value_counts(normalize=True).sort_index()
```
A análise revelou concentração de 6 a 8 ocorrências na maioria dos dias, com picos pontuais acima de 10 — subsidiando decisões de dimensionamento de equipe de atendimento.

---

## 👥 Grupo Datateston

| Nomes |
|---|---|
| Douglas da Silva Candido |
| Elias Antonio da Silva |
| Guilherme Prado Farroco |
| Guilherme Santos Souza |
| Marcus Vinicius Pionte Kosky |
