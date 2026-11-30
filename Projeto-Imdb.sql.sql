-- 1. Criando o database	
create database ProjetoIMDB
go
use ProjetoIMDB
go

-- 2. Tabela de staging
create table imdb_top250_movies
(
    id                   nvarchar(500),
    url                  nvarchar(500),
    primaryTitle         nvarchar(500),
    originalTitle        nvarchar(500),
    type                 nvarchar(500),
    parentImdbId         nvarchar(500),
    description          nvarchar(max),
    primaryImage         nvarchar(max),
    thumbnails           nvarchar(max),
    trailer              nvarchar(500),
    contentRating        nvarchar(500),
    startYear            nvarchar(500),
    endYear              nvarchar(500),
    releaseDate          nvarchar(500),
    interests            nvarchar(max),
    countriesOfOrigin    nvarchar(max),
    externalLinks        nvarchar(max),
    spokenLanguages      nvarchar(max),
    filmingLocations     nvarchar(max),
    productionCompanies  nvarchar(max),
    budget               nvarchar(500),
    grossWorldwide       nvarchar(500),
    genres               nvarchar(max),
    isAdult              nvarchar(500),
    runtimeMinutes       nvarchar(500),
    averageRating        nvarchar(500),
    numVotes             nvarchar(500),
    metascore            nvarchar(500)
);
go

-- 3. Importar o CSV
bulk insert imdb_top250_movies
from 'C:\Users\isaque\OneDrive\Desktop\Estudos\Projeto IMDB\imdb_top_250_movies.csv'
with
(
    format = 'CSV',
    firstrow = 2,
    fieldterminator = ',',
    rowterminator = '0x0a',
    fieldquote = '"',
    codepage = '65001'
    );
go

-- 4. View principal
create view vw_filme
as 
select
	id,
	primaryTitle as titulo,
	primaryImage as imagem,
	coalesce(nullif(contentRating, ''), 'Sem classificação') as classificacao_indicativa,,
	try_cast(nullif(startYear,'') as int) as ano_lancamento,
	try_cast(nullif(releaseDate,'') as date) as data_lancamento,
	try_cast(nullif(budget,'') as decimal(18,2)) as orcamento,
	try_cast(nullif(grossWorldWide,'') as decimal(18,2)) as bilheteria_bruta,
	try_cast(try_cast(nullif(runtimeMinutes,'') as decimal(10,2)) as int) as tempo_de_duracao,
	try_cast(nullif(averageRating,'') as decimal(3,1)) as nota_do_publico,
	try_cast(nullif(metascore,'') as decimal(18,2)) as nota_da_critica
from imdb_top250_movies
go

--5. View de países
create view vw_filmes_pais
as 
select
    id,
    trim(value) as pais
from imdb_top250_movies
cross apply string_split(
    replace(replace(replace(countriesOfOrigin, '[', ''), ']', ''), '''', ''),
    ',')
go

--6. View de gêneros
create view vw_filmes_genero
as 

select
    id,
    trim(value) as genero
from imdb_top250_movies
cross apply string_split(
    replace(replace(replace(genres, '[', ''), ']', ''), '''', ''),
    ',')
go

--7. View de descrição
create view vw_descricao_filme
as
select
	id,
	[description]
from imdb_top250_movies
go

select id, titulo, ano_lancamento
from vw_filme
order by ano_lancamento, titulo;