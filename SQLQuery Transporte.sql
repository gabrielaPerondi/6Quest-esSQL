CREATE TABLE Motoristas (
    IdMotorista INT PRIMARY KEY,
    Nome VARCHAR(100),
    CNH VARCHAR(20) 
);
CREATE TABLE Viagens (
    IdViagem INT PRIMARY KEY,
    IdMotorista INT,
    Origem VARCHAR(100),
    Destino VARCHAR(100),
    Data DATE,
    DistanciaKm DECIMAL(10, 2),
);

INSERT INTO Motoristas (IdMotorista, Nome, CNH) VALUES
(1, 'Carlos Silva', '12345678900'),
(2, 'Mariana Costa', '98765432100'),
(3, 'João Pereira', '45678912300'),
(4, 'Ana Souza', '32165498700'),
(5, 'Lucas Almeida', '65498732100');

INSERT INTO Viagens (IdViagem, IdMotorista, Origem, Destino, Data, DistanciaKm) VALUES
(1, 1, 'São Paulo', 'Rio de Janeiro', '2025-08-10', 430.5),
(2, 1, 'Rio de Janeiro', 'Belo Horizonte', '2025-08-12', 450.0),
(3, 2, 'Curitiba', 'Porto Alegre', '2025-08-11', 450.0),
(4, 3, 'Fortaleza', 'Natal', '2025-08-13', 280.0),
(5, 5, 'Salvador', 'Recife', '2025-08-14', 800.0),
(6, 4, '', '', '',0);


SELECT *
FROM Viagens
WHERE IdMotorista = 1
ORDER BY Data;

SELECT Motoristas.IdMotorista, Nome,
SUM(DistanciaKm) AS DistanciaTotal
FROM Motoristas 
INNER JOIN Viagens ON Motoristas.IdMotorista = Viagens.IdMotorista
GROUP BY Motoristas.IdMotorista, Nome;

SELECT *FRom Viagens
Where DistanciaKm>500

SELECT  Motoristas.IdMotorista,Motoristas.Nome, Motoristas.CNH
FROM Motoristas 
INNER JOIN Viagens  ON  Motoristas.IdMotorista = Viagens.IdMotorista
WHERE Viagens.DistanciaKm = 0;

