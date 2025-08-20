CREATE TABLE Filmes(
idFilmes int PRIMARY KEY,
Titulo NVARCHAR(100),
Genero NVARCHAR(100),
Ano DATE
);

CREATE TABLE Sessoes(
idSessao INT  PRIMARY KEY,
idFilme INT,
Datas DATE,
Hora TIME
);

INSERT INTO Filmes (idFilmes, Titulo, Genero, Ano) VALUES
(1, 'Vingadores: Ultimato', 'Ação', '2019-04-26'),
(2, 'Interestelar', 'Ficção Científica', '2014-11-06'),
(3, 'John Wick 4', 'Ação', '2023-03-24'),
(4, 'Parasita', 'Drama', '2019-05-30'),
(5, 'Top Gun: Maverick', 'Ação', '2022-05-27'),
(6, 'O Grande Hotel Budapeste', 'Comédia', '2014-03-06'),
(7, 'Mad Max: Estrada da Fúria', 'Ação', '2015-05-14'),
(8, 'A Origem', 'Ficção Científica', '2010-07-22'),
(9, 'O Poderoso Chefão', 'Drama', '1972-03-24'),
(10, 'Homem-Aranha: Sem Volta Para Casa', 'Ação', '2021-12-17');

INSERT INTO Sessoes (idSessao, idFilme, Datas, Hora) VALUES
(1, 1, '2022-07-10', '18:30:00'), 
(2, 3, '2024-03-28', '20:00:00'), 
(3, 5, '2025-01-15', '19:45:00'), 
(4, 2, '2023-05-05', '21:00:00'), 
(5, 4, '2020-11-02', '17:00:00'),
(6, 6, '2022-09-10', '16:00:00'),
(7, 7, '2018-06-22', '22:00:00'),
(8, 10, '2023-12-01', '20:30:00'),
(9, 3, '2025-08-17', '21:15:00'), 
(10, 9, '2021-10-15', '15:00:00');


SELECT*FROM Filmes WHERE Genero = 'Ação';
SELECT*FROM Sessoes
SELECT * FROM Filmes

--Mostrar todas as sessões de filmes que estrearam após 2020.--
SELECT *FROM Filmes
INNER JOIN Sessoes ON Filmes.idFilmes=Sessoes.idFilme
Where Datas>'2020'

--Contar quantas sessões existem para cada filme.--
SELECT  COUNT(idSessao) AS TotalSessoes
FROM Sessoes 
INNER JOIN Filmes  ON IdFilme = IdFilme
GROUP BY IdFilme;

--Listar o título e a data de todas as sessões programadas.--
SELECT Titulo, Datas
FROM Sessoes 
INNER JOIN Filmes ON IdFilme = IdFilme
ORDER BY Datas;



