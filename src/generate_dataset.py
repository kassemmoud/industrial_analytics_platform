from pathlib import Path
import random
import pandas as pd
import numpy as np

# ==========================================
# CONFIGURAÇÕES
# ==========================================

random.seed(42)
np.random.seed(42)

ROOT = Path(__file__).resolve().parent.parent
DATA_RAW = ROOT / "data" / "raw"
DATA_RAW.mkdir(parents=True, exist_ok=True)

DIAS = 180
DATA_INICIAL = "2026-01-01"

# ==========================================
# TABELAS BASE
# ==========================================

maquinas = pd.DataFrame({
    "id_maquina": range(1, 11),
    "nome_maquina": [
        "Torno CNC 01", "Torno CNC 02", "Fresadora 01",
        "Prensa 01", "Prensa 02", "Injetora 01",
        "Injetora 02", "Montagem 01", "Montagem 02",
        "Robô Solda 01"
    ],
    "setor": [
        "Usinagem", "Usinagem", "Usinagem",
        "Estamparia", "Estamparia", "Injeção",
        "Injeção", "Montagem", "Montagem", "Solda"
    ],
    "tipo_maquina": [
        "Torno CNC", "Torno CNC", "Fresadora",
        "Prensa Hidráulica", "Prensa Mecânica", "Injetora Plástica",
        "Injetora Plástica", "Linha de Montagem", "Linha de Montagem",
        "Robô de Solda"
    ],
    "capacidade_hora": [120, 110, 95, 150, 140, 180, 170, 200, 190, 160],
    "data_instalacao": [
        "2020-03-15", "2021-07-22", "2019-11-10",
        "2018-05-30", "2022-01-18", "2020-09-05",
        "2021-12-12", "2019-04-08", "2020-06-25", "2023-02-14"
    ],
    "status_maquina": ["Ativa"] * 10
})

operadores = pd.DataFrame({
    "id_operador": range(1, 9),
    "nome_operador": [
        "Carlos Silva", "Marcos Oliveira", "João Santos", "Ana Costa",
        "Pedro Lima", "Fernanda Souza", "Lucas Martins", "Juliana Rocha"
    ],
    "turno": ["A", "A", "B", "B", "C", "C", "A", "B"],
    "nivel_experiencia": [
        "Junior", "Pleno", "Senior", "Pleno",
        "Junior", "Senior", "Pleno", "Senior"
    ],
    "data_admissao": [
        "2023-01-10", "2021-08-15", "2019-03-12", "2022-04-20",
        "2024-02-05", "2018-09-18", "2020-07-11", "2017-12-02"
    ]
})

turnos = pd.DataFrame({
    "id_turno": [1, 2, 3],
    "nome_turno": ["Turno A", "Turno B", "Turno C"],
    "hora_inicio": ["06:00", "14:00", "22:00"],
    "hora_fim": ["14:00", "22:00", "06:00"]
})

# ==========================================
# GERAÇÃO PRODUÇÃO / DEFEITOS / DOWNTIME
# ==========================================

datas = pd.date_range(DATA_INICIAL, periods=DIAS, freq="D")

producao = []
defeitos = []
downtime = []

tipos_defeito = [
    "Risco superficial",
    "Furo incorreto",
    "Dimensão fora padrão",
    "Rebarba",
    "Montagem incorreta",
    "Peça empenada",
    "Falta solda"
]

motivos_parada = [
    "Setup",
    "Falha elétrica",
    "Falha sensor",
    "Manutenção preventiva",
    "Falta material",
    "Falha operador",
    "Limpeza",
    "Troca ferramenta"
]

id_producao = 1
id_defeito = 1
id_downtime = 1

for data in datas:
    for _, maquina in maquinas.iterrows():
        for _, turno in turnos.iterrows():

            id_maquina = int(maquina["id_maquina"])
            id_turno = int(turno["id_turno"])

            operador = operadores.sample(1).iloc[0]
            id_operador = int(operador["id_operador"])

            capacidade_hora = int(maquina["capacidade_hora"])

            quantidade_planejada = int(capacidade_hora * 8 * np.random.uniform(0.85, 1.05))
            performance = np.random.uniform(0.90, 1.05)
            quantidade_produzida = int(quantidade_planejada * performance)

            tempo_operacao_min = int(np.random.uniform(390, 480))

            producao.append({
                "id_producao": id_producao,
                "data": data.date(),
                "id_maquina": id_maquina,
                "id_operador": id_operador,
                "id_turno": id_turno,
                "quantidade_produzida": quantidade_produzida,
                "quantidade_planejada": quantidade_planejada,
                "tempo_operacao_min": tempo_operacao_min
            })

            # Defeitos
            if np.random.rand() < 0.90:
                scrap_rate = np.random.uniform(0.002, 0.03)
            else:
                scrap_rate = np.random.uniform(0.05, 0.10)

            qtd_defeitos = int(quantidade_produzida * scrap_rate)

            if qtd_defeitos > 0:
                defeitos.append({
                    "id_defeito": id_defeito,
                    "data": data.date(),
                    "id_producao": id_producao,
                    "tipo_defeito": random.choice(tipos_defeito),
                    "quantidade_defeitos": qtd_defeitos,
                    "severidade": random.choice(["Baixa", "Média", "Alta"])
                })
                id_defeito += 1

            # Downtime
            if np.random.rand() < 0.30:
                downtime.append({
                    "id_downtime": id_downtime,
                    "data": data.date(),
                    "id_maquina": id_maquina,
                    "motivo_parada": random.choice(motivos_parada),
                    "tempo_parada_min": int(np.random.uniform(10, 90)),
                    "tipo_parada": random.choice(["Planejada", "Nao Planejada"])
                })
                id_downtime += 1

            id_producao += 1

producao = pd.DataFrame(producao)
defeitos = pd.DataFrame(defeitos)
downtime = pd.DataFrame(downtime)

# ==========================================
# EXPORTAÇÃO CSV
# ==========================================

maquinas.to_csv(DATA_RAW / "maquinas.csv", index=False)
operadores.to_csv(DATA_RAW / "operadores.csv", index=False)
turnos.to_csv(DATA_RAW / "turnos.csv", index=False)
producao.to_csv(DATA_RAW / "producao.csv", index=False)
defeitos.to_csv(DATA_RAW / "defeitos.csv", index=False)
downtime.to_csv(DATA_RAW / "downtime.csv", index=False)

print("Dataset gerado com sucesso!")
print(f"Máquinas: {len(maquinas)}")
print(f"Operadores: {len(operadores)}")
print(f"Turnos: {len(turnos)}")
print(f"Produção: {len(producao)}")
print(f"Defeitos: {len(defeitos)}")
print(f"Downtime: {len(downtime)}")