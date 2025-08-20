CREATE TABLE Album(
idAlbum INT PRIMARY KEY,
Nome NVARCHAR(100),
Artista NVARCHAR(100),
AnoLAncamento INT
);

CREATE TABLE Musica(
idMusica INT PRIMARY KEY,
idAlbum INT,
Titulo NVARCHAR (100),
DuracaoSegundos INT
);

INSERT INTO Album (IdAlbum, Nome, Artista, AnoLancamento) VALUES
(1, 'Divide', 'Ed Sheeran', 2017),
(2, 'Thriller', 'Michael Jackson', 1982),
(3, 'Back in Black', 'AC/DC', 1980),
(4, '1989', 'Taylor Swift', 2014),
(5, 'Abbey Road', 'The Beatles', 1969);

INSERT INTO Musica (IdMusica, IdAlbum, Titulo, DuracaoSegundos) VALUES
(9, 1, 'Shape of You', 233),
(10, 1, 'Perfect', 263),
(11, 2, 'Billie Jean', 294),
(12, 2, 'Beat It', 258),
(13, 3, 'Hells Bells', 312),
(14, 4, 'Blank Space', 231),
(15, 5, 'Come Together', 259),
(16, 5, 'Something', 182);

SELECT * FROM Album;
SELECT * FROM Musica;

SELECT *
FROM Musica 
INNER JOIN Album  ON Album.idAlbum = Musica.idAlbum
WHERE Album.Nome = 'Thriller';


SELECT Album.Artista, COUNT(idMusica) as TotalMusica FROM Musica
INNER JOIN Album ON Album.idAlbum=Musica.idAlbum
GROUP BY Album.Artista

SELECT  MAX(DuracaoSegundos) AlbumDeMaiorDuracao FROM Musica 

Select *from Musica
WHERE DuracaoSegundos>'300'


