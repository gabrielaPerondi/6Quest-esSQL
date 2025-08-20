CREATE TABLE Pacientes( 
idPaciente INT PRIMARY KEY, 
Nome NVARCHAR(100), 
DataNascimento DATE ); 

CREATE TABLE Consultas( 
idConsulta INT PRIMARY KEY, 
idPaciente INT, 
DataConsulta DATE, 
Medico NVARCHAR(100) ); 

INSERT INTO Pacientes (IdPaciente, Nome, DataNascimento) VALUES 
(1, 'Ana Silva', '1985-03-15'), 
(2, 'Carlos Souza', '1990-07-22'), 
(3, 'Beatriz Lima', '1978-12-05'), 
(4, 'João Pedro', '2000-01-10'), 
(5, 'Mariana Oliveira', '1995-09-30'); 

INSERT INTO Consultas (IdConsulta, IdPaciente, DataConsulta, Medico) VALUES 
(1, 1, '2025-08-20', 'Dr. Almeida'), 
(2, 2, '2025-08-21', 'Dra. Ferreira'), 
(3, 1, '2025-09-05', 'Dr. Almeida'), 
(4, 3, '2025-08-22', 'Dr. Costa'), 
(5, 4, '2025-08-23', 'Dra. Ferreira');

SELECT Nome,Medico FROM Consultas 
INNER JOIN Pacientes ON Consultas.idPaciente = Pacientes.idPaciente
WHERE Medico='Dr. Almeida' 

SELECT DataConsulta, COUNT(*) AS TotalConsultas 
FROM Consultas 
GROUP BY DataConsulta 
ORDER BY DataConsulta; 

SELECT * FROM Pacientes
INNER JOIN Consultas ON Consultas.idPaciente = Pacientes.idPaciente
WHERE Consultas.idPaciente IS NULL

SELECT  MAX(DataNascimento) PessoaMaisVelha FROM Pacientes