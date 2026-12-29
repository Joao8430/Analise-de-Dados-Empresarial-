Análise de Dados Empresariais com SQL
Sobre o projeto
Este projeto reúne consultas SQL para explorar dados de uma empresa a
partir de tabelas dimensionais e de fatos. O objetivo é praticar
consultas de agregação, contagem de valores distintos, filtros,
ordenação e identificação de registros relevantes.

As consultas foram escritas para SQL Server (T-SQL) e utilizam
tabelas de um modelo dimensional.
Objetivos da análise
- Identificar as lojas com maior e menor quantidade de funcionários.
- Descobrir quantas marcas, classes e cores distintas existem no
  cadastro de produtos.
- Consultar informações de funcionários, incluindo uma consulta por
  gênero e a data de contratação mais antiga entre funcionários do
  gênero masculino.
- Calcular quantidades vendidas e devolvidas em um canal específico.
- Calcular a média de renda anual de clientes classificados como
  Professional.
Estrutura de dados utilizada
  Tabela                              Finalidade observada nas consultas
  DimStore                          Informações das lojas e quantidade
de funcionários (EmployeeCount).

  DimProduct                        Cadastro de produtos, marcas,
classes e cores.

  DimEmployee                       Dados dos funcionários, como nome,
gênero, data de contratação e
e-mail.

  FactSales                         Registros de vendas, quantidade
vendida e devolvida, além da chave
do canal.

  DimChannel                        Cadastro/descrição dos canais de
venda.
DimCustomer                       Dados dos clientes, ocupação e
renda anual.
Consultas e resultados analisados
Importante: os arquivos fornecidos contêm as consultas SQL, mas
não incluem os resultados retornados pelo banco de dados. Por isso,
não é possível informar números ou nomes reais sem executar as
consultas na base. Abaixo estão descritos os resultados que cada
consulta retorna e como interpretá-los.

1. Lojas e quantidade de funcionários
Tabela: DimStore

As consultas utilizam MAX(EmployeeCount) para encontrar a maior
quantidade de funcionários registrada em uma loja e MIN(EmployeeCount)
para encontrar a menor quantidade.

Em seguida, duas consultas com TOP(1) e ORDER BY identificam o nome
da loja com maior e menor quantidade de funcionários.

Resultados retornados:
- Maior quantidade de funcionários: valor máximo de EmployeeCount.
- Loja com mais funcionários: StoreName e EmployeeCount da
  primeira loja após ordenação decrescente.
- Menor quantidade de funcionários: valor mínimo de EmployeeCount.
- Loja com menos funcionários: StoreName e EmployeeCount da
  primeira loja após ordenação crescente, desconsiderando valores
  nulos.
Consultas:
SELECT
    MAX(EmployeeCount) AS 'Maior Qtd. Funcionários'
FROM DimStore;

SELECT TOP(1)
    StoreName AS 'Nome da Loja',
    EmployeeCount AS 'Qtd. Funcionários'
FROM DimStore
ORDER BY EmployeeCount DESC;

SELECT
    MIN(EmployeeCount) AS 'Menor Qtd. Funcionários'
FROM DimStore;

SELECT TOP(1)
    StoreName,
    EmployeeCount
FROM DimStore
WHERE EmployeeCount IS NOT NULL
ORDER BY EmployeeCount ASC;
2. Diversidade de marcas, classes e cores dos produtos
Tabela: DimProduct

A consulta utiliza COUNT(DISTINCT ...) para contar quantos valores
diferentes existem nas colunas BrandName, ClassName e ColorName.

Resultados retornados:
- Qtd. Distinta da Marca: quantidade de marcas distintas.
- Qtd. Distinta de Classe: quantidade de classes distintas.
- Qtd. Distinta de Cores: quantidade de cores distintas.
SELECT
    COUNT(DISTINCT BrandName) AS 'Qtd. Distinta da Marca',
    COUNT(DISTINCT ClassName) AS 'Qtd. Distinta de Classe',
    COUNT(DISTINCT ColorName) AS 'Qtd. Distinta de Cores'
FROM DimProduct;
3. Consultas sobre funcionários
Tabela: DimEmployee

O arquivo contém duas análises:
1. Conta os registros com Gender = 'F', usando COUNT(FirstName).
2. Retorna o primeiro nome, a data de contratação e o e-mail do
   funcionário com Gender = 'M' que possui a menor HireDate.
Resultados retornados:
- Contagem de nomes preenchidos para registros com gênero F.
- Nome, data de contratação e e-mail do funcionário do gênero M com
  contratação mais antiga.
Atenção à interpretação: apesar do nome do arquivo mencionar o
funcionário mais velho, a consulta não calcula idade. Ela identifica o
funcionário contratado há mais tempo entre os registros com
Gender = 'M'. Para descobrir a pessoa de maior idade, seria necessária
uma coluna de data de nascimento.

Também há uma inconsistência no alias Nome Masculino: a consulta
filtra Gender = 'F'. O alias pode ser renomeado para refletir o
filtro, por exemplo, Qtd. Funcionários do Gênero F.
SELECT
    COUNT(FirstName) AS 'Qtd. Funcionários do Gênero F'
FROM DimEmployee
WHERE Gender = 'F';

SELECT TOP(1)
    FirstName,
    HireDate,
    EmailAddress
FROM DimEmployee
WHERE Gender = 'M'
ORDER BY HireDate ASC;
4. Quantidade vendida e quantidade devolvida
Tabela: FactSales

A consulta soma SalesQuantity e ReturnQuantity, filtrando os
registros para channelKey = 1.

Resultados retornados:
- Qtd. Vendida: soma das quantidades vendidas no canal de chave 1.
- Qtd. Devolvida: soma das quantidades devolvidas no canal de chave1.
A tabela DimChannel também é consultada no arquivo, possivelmente para
verificar a descrição associada à chave do canal.

SELECT
    SUM(SalesQuantity) AS 'Qtd. Vendida',
    SUM(ReturnQuantity) AS 'Qtd. Devolvida'
FROM FactSales
WHERE channelKey = 1;

SELECT *
FROM DimChannel;
5. Média de renda anual dos clientes profissionais
Tabela: DimCustomer

A consulta calcula a média de YearlyIncome para os clientes cuja
ocupação (Occupation) é igual a Professional.

Resultado retornado:
- Média Salarial: média da renda anual (YearlyIncome) dos
  registros filtrados.
Observação: a coluna utilizada é YearlyIncome, portanto o
resultado representa uma média de renda anual, não necessariamente
salário mensal.
SELECT
    AVG(YearlyIncome) AS 'Média Salarial'
FROM DimCustomer
WHERE Occupation = 'Professional';
