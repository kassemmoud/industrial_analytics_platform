USE IndustrialAnalyticsDB;
GO

WITH base_producao AS (
    SELECT
        p.id_producao,
        p.data,
        m.nome_maquina,
        m.setor,
        m.capacidade_hora,
        p.quantidade_produzida,
        p.quantidade_planejada,
        p.tempo_operacao_min,
        COALESCE(SUM(d.quantidade_defeitos), 0) AS total_defeitos
    FROM producao p
    JOIN maquinas m
        ON p.id_maquina = m.id_maquina
    LEFT JOIN defeitos d
        ON p.id_producao = d.id_producao
    GROUP BY
        p.id_producao,
        p.data,
        m.nome_maquina,
        m.setor,
        m.capacidade_hora,
        p.quantidade_produzida,
        p.quantidade_planejada,
        p.tempo_operacao_min
),

kpis AS (
    SELECT
        id_producao,
        data,
        nome_maquina,
        setor,
        quantidade_produzida,
        quantidade_planejada,
        tempo_operacao_min,
        total_defeitos,

        CAST(tempo_operacao_min AS FLOAT) / 480 AS disponibilidade,

        CAST(quantidade_produzida AS FLOAT) / quantidade_planejada AS performance,

        CAST((quantidade_produzida - total_defeitos) AS FLOAT) 
            / quantidade_produzida AS qualidade
    FROM base_producao
)

SELECT
    id_producao,
    data,
    nome_maquina,
    setor,
    quantidade_produzida,
    quantidade_planejada,
    total_defeitos,

    ROUND(disponibilidade * 100, 2) AS disponibilidade_percentual,
    ROUND(performance * 100, 2) AS performance_percentual,
    ROUND(qualidade * 100, 2) AS qualidade_percentual,

    ROUND(
        disponibilidade * performance * qualidade * 100,
        2
    ) AS oee_percentual
FROM kpis
ORDER BY oee_percentual DESC;