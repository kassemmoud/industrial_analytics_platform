USE IndustrialAnalyticsDB;
GO

-- 1. Produção por máquina
SELECT
    m.nome_maquina,
    m.setor,
    SUM(p.quantidade_produzida) AS total_produzido,
    SUM(p.quantidade_planejada) AS total_planejado,
    ROUND(
        CAST(SUM(p.quantidade_produzida) AS FLOAT) / SUM(p.quantidade_planejada) * 100,
        2
    ) AS eficiencia_percentual
FROM producao p
JOIN maquinas m
    ON p.id_maquina = m.id_maquina
GROUP BY m.nome_maquina, m.setor
ORDER BY eficiencia_percentual DESC;


-- 2. Scrap por produção
SELECT
    p.id_producao,
    p.data,
    m.nome_maquina,
    p.quantidade_produzida,
    COALESCE(SUM(d.quantidade_defeitos), 0) AS total_defeitos,
    ROUND(
        CAST(COALESCE(SUM(d.quantidade_defeitos), 0) AS FLOAT) / p.quantidade_produzida * 100,
        2
    ) AS scrap_percentual
FROM producao p
JOIN maquinas m
    ON p.id_maquina = m.id_maquina
LEFT JOIN defeitos d
    ON p.id_producao = d.id_producao
GROUP BY 
    p.id_producao,
    p.data,
    m.nome_maquina,
    p.quantidade_produzida
ORDER BY scrap_percentual DESC;


-- 3. Downtime por máquina
SELECT
    m.nome_maquina,
    m.setor,
    SUM(dt.tempo_parada_min) AS total_downtime_min
FROM downtime dt
JOIN maquinas m
    ON dt.id_maquina = m.id_maquina
GROUP BY m.nome_maquina, m.setor
ORDER BY total_downtime_min DESC;


-- 4. Pareto de defeitos
SELECT
    tipo_defeito,
    SUM(quantidade_defeitos) AS total_defeitos
FROM defeitos
GROUP BY tipo_defeito
ORDER BY total_defeitos DESC;


-- 5. Performance por turno
SELECT
    t.nome_turno,
    SUM(p.quantidade_produzida) AS total_produzido,
    SUM(p.quantidade_planejada) AS total_planejado,
    ROUND(
        CAST(SUM(p.quantidade_produzida) AS FLOAT) / SUM(p.quantidade_planejada) * 100,
        2
    ) AS eficiencia_turno_percentual
FROM producao p
JOIN turnos t
    ON p.id_turno = t.id_turno
GROUP BY t.nome_turno
ORDER BY eficiencia_turno_percentual DESC;