SELECT * FROM DimProduct 

SELECT 
     COUNT(DISTINCT BrandName) AS 'Qtd. Distinta da Marca', 
     COUNT(DISTINCT ClassName) AS 'Qtd. Distinta de Classe', 
     COUNT(DISTINCT ColorName) AS 'Qtd. Distinta de Cores' 
FROM 
    DimProduct 