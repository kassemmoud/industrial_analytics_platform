USE IndustrialAnalyticsDB;
GO

SELECT 'maquinas' AS tabela, COUNT(*) AS total FROM maquinas
UNION ALL
SELECT 'operadores', COUNT(*) FROM operadores
UNION ALL
SELECT 'turnos', COUNT(*) FROM turnos
UNION ALL
SELECT 'producao', COUNT(*) FROM producao
UNION ALL
SELECT 'defeitos', COUNT(*) FROM defeitos
UNION ALL
SELECT 'downtime', COUNT(*) FROM downtime;