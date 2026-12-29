SELECT * FROM DimStore

--1) Quantidade de Funcionários na Loja
SELECT 
     MAX(EmployeeCount) AS 'Maior Qtd. Funcionários' 
FROM 
     DimStore 

--2) Qual o nome dessa loja? 

SELECT 
     TOP(1) StoreName AS 'Nome da Loja', 
     EmployeeCount AS 'Qtd. Funcionários '
FROM 
     DimStore 
ORDER BY EmployeeCount DESC 

--C) Qtd Funcionários da loja com menos funcionários 

SELECT 
     MIN(EmployeeCount) AS 'Menor Qtd. Funcionários' 
FROM 
    DimStore 

--D) Qual o nome dessa Loja? 

SELECT 
     TOP(1) StoreName,
     EmployeeCount 
FROM 
     DimStore
WHERE EmployeeCount is not null 
ORDER BY EmployeeCount ASC 