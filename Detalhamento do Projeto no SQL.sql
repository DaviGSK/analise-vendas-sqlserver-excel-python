/* 1. Definindo os indicadores do Projeto

i) Total de Vendas Internet por categoria
ii) Receita Total Internet por Mês do pedido
iii) Receita e Custo Total Internet por País
iv) Total de Vendas Internet por Sexo

OBS: O ANO DE ANÁLISE SERÁ APENAS 2013(ANO DO PEDIDO)

i)
SELECT * FROM FactInternetSales
SELECT * FROM DimProductCategory - Onde quero chegar
SELECT * FROM DimProduct - Fazer um INNER JOIN para chegar na DimProductSubCategory
SELECT * FROM DimProductSubcategory - Fazer um INNER JOIN chegar na DimProductCategory

ii)
SELECT * FROM FactInternetSales

iii)
SELECT * FROM FactInternetSales
SELECT * FROM DimSalesTerritory

iv)
SELECT * FROM FactInternetSales
SELECT * FROM DimCustomer


2. Definindo as colunas da View VENDAS_INTERNET

SalesOrderNumber				(Tabela 1: FactInternetSales)
OrderDate						(Tabela 1: FactInternetSales)
EnglishProductCategoryName		(Tabela 4: DimProductCategory)
FirstName + LastName			(Tabela 2: DimCustomer)
Gender							(Tabela 2: DimCustomer)
SalesTerritoryCountry			(Tabela 3: DimSalesTerritory)
OrderQuantity					(Tabela 1: FactInternetSales)
TotalProductCost				(Tabela 1: FactInternetSales)
SalesAmount						(Tabela 1: FactInternetSales)

v)Construir a view
GO
CREATE OR ALTER VIEW VENDAS_INTERNET AS
SELECT
	SalesOrderNumber AS 'N°PEDIDO',			
	OrderDate AS 'DATA_PEDIDO',						
	EnglishProductCategoryName AS 'CATEGORIA_PEDIDO',		
	FirstName + ' ' + LastName AS 'NOME_CLIENTE',			
	Gender AS 'GÊNERO',							
	SalesTerritoryCountry AS 'PAÍS',		
	OrderQuantity AS 'QTDE_´VENDIDA',					
	TotalProductCost AS 'CUSTO_VENDA',				
	SalesAmount	AS 'RECEITA_VENDA'
FROM FactInternetSales
INNER JOIN DimProduct
	ON FactInternetSales.ProductKey = DimProduct.ProductKey
	INNER JOIN DimProductSubcategory
		ON DimProduct.ProductSubcategoryKey = DimProductSubcategory.ProductSubcategoryKey
		INNER JOIN DimProductCategory
			ON DimProductSubcategory.ProductSubcategoryKey = DimProductCategory.ProductCategoryKey
			INNER JOIN DimSalesTerritory
				ON FactInternetSales.SalesTerritoryKey = DimSalesTerritory.SalesTerritoryKey
				INNER JOIN DimCustomer
					ON FactInternetSales.CustomerKey = DimCustomer.CustomerKey
WHERE YEAR(OrderDate) = 2013
GO

vii)Integrar o Banco de Dados ao Excel com o Power Query para

*/
