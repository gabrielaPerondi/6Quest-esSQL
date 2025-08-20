CREATE TABLE Alunos(
idAluno INT PRIMARY KEY,
Nome NVARCHAR(100),
DataNascimento DATE
);

CREATE TABLE Nota(
idNota INT ,
idAluno INT NOT NULL,
Disciplina NVARCHAR(100) NULL,
Nota FlOAT,

FOREIGN KEY (idAluno) REFERENCES Alunos(idAluno)
);

INSERT INTO Alunos (idAluno,Nome,DataNascimento) VALUES
(1,'Gabriela','2008-07-07'),
(2,'Sara','2008-07-07'),
(3,'Vic','2008-07-07'),
(4,'Gabriela','2008-07-07'),
(5,'Gabriela','2008-07-07');


INSERT INTO Nota(idNota,idAluno,Disciplina,Nota) VALUES
(1,1,'Portugues',10),
(2,2,'Portugues',8),
(3,3,'Portugues',5),
(4,4,'Portugues',6),
(5,5,'Portugues',8),
(5,5,'Portugues', '');

UPDATE Nota 
SET Nota=''
WHERE idAluno= 3;

SElect * from Alunos
inner join Nota ON Alunos.idAluno=Nota.idAluno

SELECT *FROM Alunos
SELECT *FROM Nota

SElECT disciplina, AVG(Nota) MediaDasNotas FROM Nota
GROUP BY Disciplina

SELECT idAluno Nota FROM Nota WHERE Nota>7;

SELECT Alunos.idAluno, Alunos.Nome, Nota.Nota
FROM Alunos
INNER JOIN Nota ON Alunos.idAluno = Nota.idAluno
WHERE Nota.Nota ='';