USE IndustrialAnalyticsDB;
GO

DROP VIEW IF EXISTS vw_industrial_kpis;
GO

CREATE VIEW vw_industrial_kpis AS

SELECT
    p.id_producao,
    p.data,

    m.id_maquina,
    m.nome_maquina,
    m.setor,
    m.tipo_maquina,
    m.capacidade_hora,

    o.id_operador,
    o.nome_operador,
    o.nivel_experiencia,

    t.id_turno,
    t.nome_turno,

    p.quantidade_produzida,
    p.quantidade_planejada,
    p.tempo_operacao_min,

    COALESCE(SUM(d.quantidade_defeitos), 0) AS defeitos,

    CAST(p.quantidade_produzida AS FLOAT) 
        / NULLIF(p.quantidade_planejada, 0) * 100 AS eficiencia_percentual,

    CAST(COALESCE(SUM(d.quantidade_defeitos), 0) AS FLOAT)
        / NULLIF(p.quantidade_produzida, 0) * 100 AS scrap_percentual,

    CAST(p.tempo_operacao_min AS FLOAT)
        / 480 * 100 AS disponibilidade_percentual,

    CAST(
        p.quantidade_produzida - COALESCE(SUM(d.quantidade_defeitos), 0)
        AS FLOAT
    )
        / NULLIF(p.quantidade_produzida, 0) * 100 AS qualidade_percentual,

    (
        (CAST(p.tempo_operacao_min AS FLOAT) / 480)
        *
        (CAST(p.quantidade_produzida AS FLOAT) / NULLIF(p.quantidade_planejada, 0))
        *
        (
            CAST(
                p.quantidade_produzida - COALESCE(SUM(d.quantidade_defeitos), 0)
                AS FLOAT
            )
            / NULLIF(p.quantidade_produzida, 0)
        )
    ) * 100 AS oee_percentual

FROM producao p

JOIN maquinas m
    ON p.id_maquina = m.id_maquina

JOIN operadores o
    ON p.id_operador = o.id_operador

JOIN turnos t
    ON p.id_turno = t.id_turno

LEFT JOIN defeitos d
    ON p.id_producao = d.id_producao

GROUP BY
    p.id_producao,
    p.data,

    m.id_maquina,
    m.nome_maquina,
    m.setor,
    m.tipo_maquina,
    m.capacidade_hora,

    o.id_operador,
    o.nome_operador,
    o.nivel_experiencia,

    t.id_turno,
    t.nome_turno,

    p.quantidade_produzida,
    p.quantidade_planejada,
    p.tempo_operacao_min;
GO