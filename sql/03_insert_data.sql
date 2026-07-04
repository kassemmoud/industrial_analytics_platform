USE IndustrialAnalyticsDB;
GO

INSERT INTO maquinas VALUES
(1,'Torno CNC 01','Usinagem','Torno CNC',120,'2020-03-15','Ativa'),
(2,'Torno CNC 02','Usinagem','Torno CNC',110,'2021-07-22','Ativa'),
(3,'Fresadora 01','Usinagem','Fresadora',95,'2019-11-10','Ativa'),
(4,'Prensa 01','Estamparia','Prensa Hidráulica',150,'2018-05-30','Ativa'),
(5,'Prensa 02','Estamparia','Prensa Mecânica',140,'2022-01-18','Ativa'),
(6,'Injetora 01','Injeção','Injetora Plástica',180,'2020-09-05','Ativa'),
(7,'Injetora 02','Injeção','Injetora Plástica',170,'2021-12-12','Ativa'),
(8,'Montagem 01','Montagem','Linha de Montagem',200,'2019-04-08','Ativa'),
(9,'Montagem 02','Montagem','Linha de Montagem',190,'2020-06-25','Ativa'),
(10,'Robô Solda 01','Solda','Robô de Solda',160,'2023-02-14','Ativa');

INSERT INTO operadores VALUES
(1,'Carlos Silva','A','Junior','2023-01-10'),
(2,'Marcos Oliveira','A','Pleno','2021-08-15'),
(3,'João Santos','B','Senior','2019-03-12'),
(4,'Ana Costa','B','Pleno','2022-04-20'),
(5,'Pedro Lima','C','Junior','2024-02-05'),
(6,'Fernanda Souza','C','Senior','2018-09-18'),
(7,'Lucas Martins','A','Pleno','2020-07-11'),
(8,'Juliana Rocha','B','Senior','2017-12-02');

INSERT INTO turnos VALUES
(1,'Turno A','06:00','14:00'),
(2,'Turno B','14:00','22:00'),
(3,'Turno C','22:00','06:00');

INSERT INTO producao VALUES
(1,'2026-05-01',1,1,1,950,1000,420),
(2,'2026-05-01',2,2,1,880,950,410),
(3,'2026-05-01',4,3,2,1300,1400,460),
(4,'2026-05-01',6,4,2,1550,1600,450),
(5,'2026-05-02',1,5,3,900,1000,400),
(6,'2026-05-02',3,6,3,820,900,390),
(7,'2026-05-02',8,7,1,1750,1800,470),
(8,'2026-05-03',10,8,2,1400,1500,440),
(9,'2026-05-03',7,2,1,1600,1650,455),
(10,'2026-05-03',9,3,2,1700,1750,465);

INSERT INTO defeitos VALUES
(1,'2026-05-01',1,'Risco superficial',12,'Baixa'),
(2,'2026-05-01',2,'Furo incorreto',8,'Alta'),
(3,'2026-05-01',3,'Dimensão fora padrão',15,'Alta'),
(4,'2026-05-01',4,'Rebarba',10,'Média'),
(5,'2026-05-02',5,'Risco superficial',9,'Baixa'),
(6,'2026-05-02',6,'Montagem incorreta',6,'Alta'),
(7,'2026-05-02',7,'Peça empenada',5,'Média'),
(8,'2026-05-03',8,'Falta solda',7,'Alta'),
(9,'2026-05-03',9,'Rebarba',11,'Média'),
(10,'2026-05-03',10,'Dimensão fora padrão',13,'Alta');

INSERT INTO downtime VALUES
(1,'2026-05-01',1,'Setup',35,'Planejada'),
(2,'2026-05-01',2,'Falha elétrica',50,'Nao Planejada'),
(3,'2026-05-01',4,'Troca ferramenta',25,'Planejada'),
(4,'2026-05-01',6,'Falha sensor',40,'Nao Planejada'),
(5,'2026-05-02',1,'Manutenção preventiva',60,'Planejada'),
(6,'2026-05-02',3,'Falta material',30,'Nao Planejada'),
(7,'2026-05-02',8,'Setup',20,'Planejada'),
(8,'2026-05-03',10,'Falha pneumática',45,'Nao Planejada'),
(9,'2026-05-03',7,'Limpeza',15,'Planejada'),
(10,'2026-05-03',9,'Falha operador',35,'Nao Planejada');