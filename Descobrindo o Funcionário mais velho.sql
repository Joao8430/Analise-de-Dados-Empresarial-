SELECT * FROM DimEmployee 

SELECT 
     COUNT(FirstName) AS 'Nome Masculino' 
FROM 
    DimEmployee
WHERE Gender = 'F'

SELECT 
     TOP(1) FirstName, 
     HireDate,
     EmailAddress
FROM 
    DimEmployee 
WHERE Gender = 'M' 
ORDER BY HireDate ASC 