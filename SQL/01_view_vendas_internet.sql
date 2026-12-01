--i) Total de Vendas Internet por categoria
SELECT
	DISTINCT EnglishProductCategoryName AS 'Categoria',
	--SalesOrderNumber AS 'Codigo_Pedido',
	SUM(OrderQuantity) OVER(PARTITION BY EnglishProductCategoryName) AS 'Total_Vendas'
FROM FactInternetSales
INNER JOIN DimProduct
	ON FactInternetSales.ProductKey = DimProduct.ProductKey
	INNER JOIN DimProductSubcategory
		ON DimProduct.ProductSubcategoryKey = DimProductSubcategory.ProductSubcategoryKey
		INNER JOIN DimProductCategory
			ON DimProductSubcategory.ProductSubcategoryKey = DimProductCategory.ProductCategoryKey
ORDER BY Total_Vendas DESC

--ii) Receita Total Internet por Mês do pedido
DECLARE @mes INT
SET @mes = 3

SELECT
	DISTINCT OrderDate,
	SUM(SalesAmount) OVER(PARTITION BY YEAR(OrderDate))
FROM FactInternetSales
WHERE MONTH(OrderDate) = @mes

--iii) Receita e Custo Total Internet po País
SELECT
	DISTINCT SalesTerritoryCountry 'Territorios',
	SUM(SalesAmount) OVER(PARTITION BY SalesTerritoryCountry) AS 'Receita_Total',
	SUM(TotalProductCost) OVER(PARTITION BY SalesTerritoryCountry) AS 'Custo_Total'
FROM FactInternetSales
INNER JOIN DimSalesTerritory
	ON FactInternetSales.SalesTerritoryKey = DimSalesTerritory.SalesTerritoryKey
ORDER BY Receita_Total DESC

--iv) Total de Vendas Internet por Sexo
 SELECT DISTINCT
    Gender AS 'Genero',
    SUM(OrderQuantity) OVER(PARTITION BY Gender) AS 'Total_Vendas'
FROM FactInternetSales
INNER JOIN DimCustomer
    ON FactInternetSales.CustomerKey = DimCustomer.CustomerKey
WHERE YEAR(OrderDate) = 2013
ORDER BY Total_Vendas DESC

--v)View Vendas_Internet
GO
CREATE OR ALTER VIEW VENDAS_INTERNET AS
SELECT
	FIS.SalesOrderNumber AS 'N°PEDIDO',			
	FIS.OrderDate AS 'DATA_PEDIDO',						
	DPC.EnglishProductCategoryName AS 'CATEGORIA_PEDIDO',		
	DC.FirstName + ' ' + LastName AS 'NOME_CLIENTE',			
	DC.Gender AS 'GÊNERO',							
	DST.SalesTerritoryCountry AS 'PAÍS',		
	FIS.OrderQuantity AS 'QTDE_VENDIDA',					
	FIS.TotalProductCost AS 'CUSTO_VENDA',				
	FIS.SalesAmount	AS 'RECEITA_VENDA'
FROM FactInternetSales FIS
INNER JOIN DimProduct DP
	ON FIS.ProductKey = DP.ProductKey
	INNER JOIN DimProductSubcategory DPS
		ON DP.ProductSubcategoryKey = DPS.ProductSubcategoryKey
		INNER JOIN DimProductCategory DPC
			ON DPS.ProductCategoryKey = DPC.ProductCategoryKey
INNER JOIN DimSalesTerritory DST
	ON FIS.SalesTerritoryKey = DST.SalesTerritoryKey
INNER JOIN DimCustomer DC
	ON FIS.CustomerKey = DC.CustomerKey
WHERE YEAR(OrderDate) = 2013
GO

SELECT * FROM VENDAS_INTERNET
