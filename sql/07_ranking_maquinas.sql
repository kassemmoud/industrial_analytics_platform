USE IndustrialAnalyticsDB;
GO

WITH kpi_maquinas AS (
    SELECT
        m.nome_maquina,
        m.setor,
        SUM(p.quantidade_produzida) AS total_produzido,
        SUM(p.quantidade_planejada) AS total_planejado,
        SUM(p.tempo_operacao_min) AS total_tempo_operacao,
        COALESCE(SUM(d.quantidade_defeitos), 0) AS total_defeitos
    FROM producao p
    JOIN maquinas m
        ON p.id_maquina = m.id_maquina
    LEFT JOIN defeitos d
        ON p.id_producao = d.id_producao
    GROUP BY
        m.nome_maquina,
        m.setor
),

ranking AS (
    SELECT
        nome_maquina,
        setor,
        total_produzido,
        total_planejado,
        total_defeitos,

        ROUND(CAST(total_produzido AS FLOAT) / total_planejado * 100, 2) AS eficiencia_percentual,

        ROUND(CAST(total_defeitos AS FLOAT) / total_produzido * 100, 2) AS scrap_percentual,

        RANK() OVER (
            ORDER BY CAST(total_produzido AS FLOAT) / total_planejado DESC
        ) AS ranking_eficiencia
    FROM kpi_maquinas
)

SELECT *
FROM ranking
ORDER BY ranking_eficiencia;