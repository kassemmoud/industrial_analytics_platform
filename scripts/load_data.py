from pathlib import Path
import pandas as pd
from sqlalchemy import create_engine, text

# ==========================================
# CONEXÃO SQL SERVER
# ==========================================

server = r'(localdb)\MSSQLLocalDB'
database = 'IndustrialAnalyticsDB'

connection_string = (
    f"mssql+pyodbc://@{server}/{database}"
    "?driver=ODBC+Driver+17+for+SQL+Server"
    "&trusted_connection=yes"
)

engine = create_engine(connection_string)

# ==========================================
# CAMINHOS DO PROJETO
# ==========================================

ROOT = Path(__file__).resolve().parent.parent

DATA = ROOT / 'data' / 'raw'

# ==========================================
# ARQUIVOS CSV
# ==========================================

arquivos = {

    'maquinas': DATA / 'maquinas.csv',

    'operadores': DATA / 'operadores.csv',

    'turnos': DATA / 'turnos.csv',

    'producao': DATA / 'producao.csv',

    'defeitos': DATA / 'defeitos.csv',

    'downtime': DATA / 'downtime.csv'

}

# ==========================================
# LIMPAR DADOS ANTIGOS
# ==========================================

print('Limpando banco...')

with engine.begin() as conn:

    conn.execute(text("""

        DELETE FROM defeitos;

        DELETE FROM downtime;

        DELETE FROM producao;

        DELETE FROM operadores;

        DELETE FROM turnos;

        DELETE FROM maquinas;

    """))

print('Banco limpo.')

# ==========================================
# CARGA ETL CSV → SQL SERVER
# ==========================================

for tabela, arquivo in arquivos.items():

    print(f'Carregando {tabela}...')

    df = pd.read_csv(arquivo)

    df.to_sql(

        tabela,

        engine,

        if_exists='append',

        index=False

    )

    print(f'{tabela} carregada.')

print('\nCarga concluída com sucesso.')