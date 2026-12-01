# Análise de Vendas Internet: SQL Server, Excel e Python

Projeto de integração entre SQL Server, Excel (Power Query) e Python
para analisar vendas online de 2013 do banco ContosoRetailDW.

## Objetivo
Responder perguntas de negócio:
- Total de vendas por categoria
- Receita por mês
- Receita e custo por país
- Vendas por gênero

## Tecnologias
SQL Server · T-SQL · Excel · Power Query · Python (pyodbc, pandas)

## O que foi feito
- View `VENDAS_INTERNET` unindo 6 tabelas com INNER JOIN
- Consultas analíticas com funções de janela (SUM OVER PARTITION BY)
- Integração do banco com o Excel via Power Query
- Conexão, leitura e inserção de dados via Python

## Estrutura do repositório
- `sql/`: scripts da view e das consultas
- `python/`: notebooks de leitura e escrita
- `excel/`: planilha com a integração
- `imagens/`: prints do resultado

## Resultado
![Dashboard](<img width="1088" height="622" alt="Captura de tela 2026-12-01 182027" src="https://github.com/user-attachments/assets/21635a88-3620-4db7-a607-33051d1686bb" />)

## Como reproduzir
1. Instale o SQL Server e restaure o banco ContosoRetailDW
2. Execute `sql/view_vendas_internet.sql`
3. Ajuste o servidor nos notebooks e rode-os com Python 3.12

## Autor
Davi Gomes da Silva · [LinkedIn](https://www.linkedin.com/in/davigomesti/)
