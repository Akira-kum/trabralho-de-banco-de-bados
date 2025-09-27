create database petLove;
use petLove;

create table abrigo(
id_abrigo int primary key auto_increment,
nomeFantasia varchar (20) not null,
razaoSocial varchar (20) not null,
cnpj varchar (14) unique not null,
endereco varchar(20) not null
);
CREATE TABLE TelefoneAbrigo (
id_tel INT PRIMARY KEY AUTO_INCREMENT,
id_abrigo INT NOT NULL,
telefone VARCHAR(15) NOT NULL,
FOREIGN KEY (id_abrigo) REFERENCES abrigo(id_abrigo)
);

create table animal(
id_registro int primary key auto_increment,
nomeAnimal varchar (20) not null,
idade int not null,
sexo varchar(10) not null,
cor varchar(10) not null,
FOREIGN KEY (id_abrigo) REFERENCES Abrigo(id_abrigo)
);

CREATE TABLE Cachorro (
id_registro INT PRIMARY KEY,
porte VARCHAR(20) NOT NULL,
necessidade_especial BOOLEAN DEFAULT FALSE,
vacina_obrigatoria BOOLEAN DEFAULT FALSE,
FOREIGN KEY (id_registro) REFERENCES animal(id_registro)
);
CREATE TABLE Gato (
    id_registro INT PRIMARY KEY,
    independencia VARCHAR(50),
    FOREIGN KEY (id_registro) REFERENCES Animal(id_registro)
);
create table padrinho (
cpf varchar (11) primary key unique not null,
nomeCompleto varchar (70) not null,
dataNascimento date not null
);

CREATE TABLE TelefonePadrinho (
    id_tel INT PRIMARY KEY AUTO_INCREMENT,
    cpf VARCHAR(11) NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    FOREIGN KEY (cpf) REFERENCES Padrinho(cpf)
);
CREATE TABLE EmailPadrinho (
    id_email INT PRIMARY KEY AUTO_INCREMENT,
    cpf VARCHAR(11) NOT NULL,
    email VARCHAR(70) UNIQUE NOT NULL,
    FOREIGN KEY (cpf) REFERENCES Padrinho(cpf)
);

create table Apadrinhamento (
id_apadrinhamento  int primary key auto_increment,
dataInicio date not null, 
cpf varchar (11) unique not null
);

create table contribuicao (
id_contribuicao int primary key auto_increment,
dataContribuicao date not null,
valorContribuicao float not null
);

create table patrocinador(
id_patrocinador int primary key auto_increment,
nomeFantasiaPatrocinador varchar (20) not null,
razaoSocialPatrocinador varchar (20) not null,
cnpj varchar (14) unique not null,
telefone varchar(15) not null  

);

INSERT INTO TelefoneAbrigo (id_abrigo, telefone, tipo) VALUES
(1,'11999990000','Comercial'),
(1,'11988881111','Celular'),
(2,'11977770000','Comercial');

INSERT INTO Padrinho (cpf, nomeCompleto, dataNascimento) VALUES
('11122233344','Ana Silva','1985-03-10'),
('22233344455','Joao Pereira','1978-11-02'),
('33344455566','Mariana Costa','1992-07-15');

INSERT INTO TelefonePadrinho (cpf, telefone, tipo) VALUES
('11122233344','21999990000','Celular'),
('11122233344','2133334444','Residencial'),
('22233344455','21911112222','Celular');

INSERT INTO EmailPadrinho (cpf, email) VALUES
('11122233344','ana.silva@email.com'),
('22233344455','joao.pereira@email.com');

INSERT INTO Patrocinador (nomeFantasiaPatrocinador, razaoSocialPatrocinador, cnpj, telefone, contato_nome)
VALUES
('PetShop Feliz','PetShop Feliz Comercio Ltda','55566677000100','1133334444','Vendas Pet'),
('Empresa X','Empresa X S/A','99988877000111','1122223333','Depto. RSE');

INSERT INTO Animal (id_abrigo, nomeAnimal, idade, sexo, cor, observacoes)
VALUES
(1,'Rex',4,'Macho','Marrom','Enérgico, gosta de passear'),
(1,'Luna',2,'Fêmea','Preta','Calma, sociável'),
(2,'Mingau',3,'Macho','Cinza','Dorminhoco');

INSERT INTO Cachorro (id_registro, porte, necessidade_especial, vacina_obrigatoria)
VALUES (1,'Grande',FALSE,TRUE);

INSERT INTO Cachorro (id_registro, porte, necessidade_especial, vacina_obrigatoria)
VALUES (2,'Pequeno',FALSE,TRUE);

INSERT INTO Gato (id_registro, independencia) VALUES (3,'Alta');

INSERT INTO Apadrinhamento (dataInicio, cpf, id_registro, obs)
VALUES
('2024-01-10','11122233344',1,'Apoio mensal'),
('2024-05-20','22233344455',2,'Apoio eventual');

iNSERT INTO Contribuicao (dataContribuicao, valorContribuicao, cpf, forma_pagamento, descricao)
VALUES
('2025-03-01',150.00,'11122233344','Pix','Doação mensal'),
('2025-04-15',500.00,NULL,1,'Transferencia','Apoio de empresa');

INSERT INTO Contribuicao (dataContribuicao, valorContribuicao, id_patrocinador, forma_pagamento, descricao)
VALUES
('2025-04-15',500.00,1,'Transferencia','Patrocínio evento');

SELECT a.id_registro, a.nomeAnimal, a.idade, a.sexo, a.cor, ab.nomeFantasia AS abrigo,
       CASE 
         WHEN c.id_registro IS NOT NULL THEN 'Cachorro'
         WHEN g.id_registro IS NOT NULL THEN 'Gato'
         ELSE 'Outro'
       END AS tipo
FROM Animal a
JOIN Abrigo ab ON a.id_abrigo = ab.id_abrigo
LEFT JOIN Cachorro c ON a.id_registro = c.id_registro
LEFT JOIN Gato g ON a.id_registro = g.id_registro
ORDER BY ab.nomeFantasia, a.nomeAnimal;

SELECT ab.id_abrigo, ab.nomeFantasia, COUNT(a.id_registro) AS total_animais
FROM Abrigo ab
LEFT JOIN Animal a ON ab.id_abrigo = a.id_abrigo
GROUP BY ab.id_abrigo, ab.nomeFantasia;

SELECT p.cpf, p.nomeCompleto, COUNT(ap.id_registro) AS qtd_apadrinhados
FROM Padrinho p
LEFT JOIN Apadrinhamento ap ON p.cpf = ap.cpf
GROUP BY p.cpf, p.nomeCompleto
ORDER BY qtd_apadrinhados DESC;

SELECT pat.id_patrocinador, pat.nomeFantasiaPatrocinador, 
       SUM(c.valorContribuicao) AS total_contribuido,
       COUNT(c.id_contribuicao) AS nr_donacoes
FROM Patrocinador pat
LEFT JOIN Contribuicao c ON pat.id_patrocinador = c.id_patrocinador
GROUP BY pat.id_patrocinador, pat.nomeFantasiaPatrocinador;

SELECT c.id_contribuicao, c.dataContribuicao, c.valorContribuicao, c.forma_pagamento, c.descricao
FROM Contribuicao c
WHERE c.cpf = '11122233344'
ORDER BY c.dataContribuicao DESC;

SELECT p.cpf, p.nomeCompleto, tp.telefone AS telefone, ep.email
FROM Padrinho p
LEFT JOIN TelefonePadrinho tp ON p.cpf = tp.cpf
LEFT JOIN EmailPadrinho ep ON p.cpf = ep.cpf
WHERE p.cpf = '11122233344';

SELECT a.id_registro, a.nomeAnimal, c.vacina_obrigatoria
FROM Animal a
JOIN Cachorro c ON a.id_registro = c.id_registro
WHERE c.vacina_obrigatoria = TRUE;

UPDATE TelefoneAbrigo
SET telefone = '11955554444'
WHERE id_tel = 2;

UPDATE Animal
SET observacoes = CONCAT(IFNULL(observacoes, ''), ' | Vacinado em 2025-08-01')
WHERE id_registro = 1;

UPDATE Contribuicao
SET valorContribuicao = 200.00, descricao = 'Ajuste de valor'
WHERE id_contribuicao = 1;

UPDATE Cachorro
SET necessidade_especial = TRUE
WHERE id_registro = 2;

UPDATE Animal
SET id_abrigo = 2
WHERE id_registro = 2;