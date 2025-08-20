CREATE TABLE Generos(
id INT PRIMARY KEY NOT NULL,
Genero VARCHAR(20)NULL
);

CREATE TABLE Filmes(
id INT PRIMARY KEY NOT NULL,
Nome VARCHAR(50) NULL,
Ano INT NULL,
Duracao INT NULL
);

CREATE TABLE FilmesGenero(
id INT PRIMARY KEY NOT NULL,
idGenero INT NULL,
idFilme INT NULL

CONSTRAINT fk_FilmesGenero_idGenero Foreign key (idGenero)
REFERENCES Generos(id),
CONSTRAINT fk_FilmesGenero_idFilmes Foreign key (idFilme)
REFERENCES Filmes(id)

);

CREATE TABLE Atores(
id INT PRIMARY KEY NOT NULL,
PrimeiroNome VARCHAR(20) NULL,
UltimoNome VARCHAR(20) NULL,
Genero VARCHAR(1)NULL
);

CREATE TABLE ElencoFilme(
id INT PRIMARY KEY NOT NULL,
idAtor INT NOT NULL,
idFilme INT NULL,
Papel VARCHAR(30) NULL,

CONSTRAINT fk_ElencoFilme_idFilme FOREIGN KEY (idFilme)
REFERENCES Filmes(id),
CONSTRAINT fk_ElencoFilme_idAtor FOREIGN KEY (idAtor)
REFERENCES Atores(id)
);

INSERT INTO Generos (id, Genero) VALUES
(1, 'Ação'),
(2, 'Drama'),
(3, 'Comédia'),
(4, 'Mistério'),
(5, 'Ficção Científica');

INSERT INTO Filmes (id, Nome, Ano, Duracao) VALUES
(1, 'De Volta para o Futuro', 1985, 116),
(2, 'Clube da Luta', 1999, 139),
(3, 'O Sexto Sentido', 1999, 107),
(4, 'Titanic', 1997, 195),
(5, 'Matrix', 1999, 136),
(6, 'A Origem', 2010, 148);

INSERT INTO FilmesGenero (id, idGenero, idFilme) VALUES
(1, 5, 1),  
(2, 2, 2), 
(3, 4, 3), 
(4, 2, 4),  
(5, 5, 5), 
(6, 5, 6);  

INSERT INTO Atores (id, PrimeiroNome, UltimoNome, Genero) VALUES
(1, 'Michael', 'J. Fox', 'M'),
(2, 'Brad', 'Pitt', 'M'),
(3, 'Haley', 'Joel Osment', 'M'),
(4, 'Leonardo', 'DiCaprio', 'M'),
(5, 'Keanu', 'Reeves', 'M'),
(6, 'Ellen', 'Page', 'F'),
(7, 'Kate', 'Winslet', 'F');

INSERT INTO ElencoFilme (id, idAtor, idFilme, Papel) VALUES
(1, 1, 1, 'Marty McFly'),        
(2, 2, 2, 'Tyler Durden'),      
(3, 3, 3, 'Cole Sear'),         
(4, 4, 4, 'Jack Dawson'),       
(5, 7, 4, 'Rose DeWitt Bukater'),
(6, 5, 5, 'Neo'),               
(7, 6, 6, 'Ariadne');        

-- Buscar o nome e ano dos filmes
SELECT Nome, Ano FROM Filmes 

--Buscar o nome e ano dos filmes, ordenados por ordem crescente pelo ano
SELECT Nome,Ano FROM  Filmes
ORDER BY ano ASC;

--Buscar pelo filme de volta para o futuro, trazendo o nome, ano e a duração
SELECT Nome,Ano, Duracao From Filmes
Where Nome='De Volta para o Futuro';

--Buscar os filmes lançados em 1997
Select Nome, Ano From Filmes 
Where Ano=1997;

--Buscar os filmes lançados APÓS o ano 2000
SELECT Nome, Ano FROM Filmes 
WHERE Ano>2000

--Buscar os filmes com a duracao maior que 100 e menor que 150, ordenando pela duracao em ordem crescente
SELECT * FROM Filmes 
where Duracao>100 AND Duracao<150
ORDER BY  Duracao ASC;

-- Buscar a quantidade de filmes lançadas no ano, agrupando por ano, ordenando pela duracao em ordem decrescente
SELECT Ano, COUNT(*) QuantidadeFilmes
FROM Filmes
GROUP BY Ano
ORDER BY QuantidadeFilmes DESC;

--Buscar os Atores do gênero masculino, retornando o PrimeiroNome, UltimoNome

SELECT PrimeiroNome, UltimoNome FROM Atores 
WHEre Genero='M';

--Buscar os Atores do gênero feminino, retornando o PrimeiroNome, UltimoNome, e ordenando pelo PrimeiroNome

Select PrimeiroNome, UltimoNome FROM Atores
Where Genero='F'
ORDER BY  PrimeiroNome ASC;

--Buscar o nome do filme e o gênero
SELECT Filmes.Nome, Generos.Genero FROm Filmes
INNER JOIN FilmesGenero ON Filmes.id = FilmesGenero.idFilme
INNER JOIN Generos ON FilmesGenero.idGenero = Generos.id;

--Buscar o nome do filme e o gênero do tipo "Mistério"
SELECT Filmes.Nome, Generos.Genero From Filmes
INNER JOIN FilmesGenero ON Filmes.id = FilmesGenero.idFilme
INNER JOIN Generos ON FilmesGenero.idGenero = Generos.id
Where Generos.Genero='Mistério'

--Buscar o nome do filme e os atores, trazendo o PrimeiroNome, UltimoNome e seu Papel

SELECT  Filmes.Nome,Atores.PrimeiroNome, Atores.UltimoNome, ElencoFilme.Papel 
From Atores
INNER JOIN ElencoFilme ON Atores.id=ElencoFilme.idAtor
INNER JOIN Filmes ON ElencoFilme.idFilme=Filmes.id;



