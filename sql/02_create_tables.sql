USE IndustrialAnalyticsDB;
GO

USE IndustrialAnalyticsDB;
GO

DROP TABLE IF EXISTS defeitos;
DROP TABLE IF EXISTS downtime;
DROP TABLE IF EXISTS producao;
DROP TABLE IF EXISTS operadores;
DROP TABLE IF EXISTS turnos;
DROP TABLE IF EXISTS maquinas;
GO

CREATE TABLE maquinas (
    id_maquina INT PRIMARY KEY,
    nome_maquina VARCHAR(100),
    setor VARCHAR(50),
    tipo_maquina VARCHAR(100),
    capacidade_hora INT,
    data_instalacao DATE,
    status_maquina VARCHAR(30)
);

CREATE TABLE operadores (
    id_operador INT PRIMARY KEY,
    nome_operador VARCHAR(100),
    turno VARCHAR(10),
    nivel_experiencia VARCHAR(30),
    data_admissao DATE
);

CREATE TABLE turnos (
    id_turno INT PRIMARY KEY,
    nome_turno VARCHAR(50),
    hora_inicio TIME,
    hora_fim TIME
);

CREATE TABLE producao (
    id_producao INT PRIMARY KEY,
    data DATE,
    id_maquina INT,
    id_operador INT,
    id_turno INT,
    quantidade_produzida INT,
    quantidade_planejada INT,
    tempo_operacao_min INT,

    FOREIGN KEY (id_maquina) REFERENCES maquinas(id_maquina),
    FOREIGN KEY (id_operador) REFERENCES operadores(id_operador),
    FOREIGN KEY (id_turno) REFERENCES turnos(id_turno)
);

CREATE TABLE defeitos (
    id_defeito INT PRIMARY KEY,
    data DATE,
    id_producao INT,
    tipo_defeito VARCHAR(100),
    quantidade_defeitos INT,
    severidade VARCHAR(30),

    FOREIGN KEY (id_producao) REFERENCES producao(id_producao)
);

CREATE TABLE downtime (
    id_downtime INT PRIMARY KEY,
    data DATE,
    id_maquina INT,
    motivo_parada VARCHAR(100),
    tempo_parada_min INT,
    tipo_parada VARCHAR(50),

    FOREIGN KEY (id_maquina) REFERENCES maquinas(id_maquina)
);