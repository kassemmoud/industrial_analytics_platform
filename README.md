# Industrial Analytics Platform

> Projeto de analytics industrial voltado à estruturação de dados produtivos, cálculo de KPIs operacionais e geração de visualizações para apoio à tomada de decisão.

---

## 📌 Resumo do Projeto

O **Industrial Analytics Platform** é um projeto de análise de dados industriais desenvolvido para simular, estruturar e analisar informações de um ambiente produtivo. O projeto trabalha com dados de máquinas, operadores, turnos, produção, defeitos e paradas operacionais, permitindo a criação de indicadores relevantes para acompanhamento de desempenho industrial.

A solução utiliza **Python**, **SQL Server**, **Pandas**, **SQLAlchemy**, **Jupyter Notebook**, **Matplotlib** e **Seaborn** para criar uma base analítica, carregar dados em banco relacional, calcular KPIs industriais e gerar visualizações gráficas. O projeto é aplicável a cenários de manufatura, melhoria contínua, qualidade, produtividade e gestão operacional.

```text
Dados Industriais → Banco SQL Server → Consultas Analíticas → KPIs → Visualizações → Insights Operacionais
```

---

## 🎯 Objetivo

O objetivo principal do projeto é criar uma base analítica industrial capaz de organizar dados operacionais e apoiar análises de desempenho produtivo.

O projeto busca responder perguntas como:

- Quais máquinas apresentam melhor ou pior desempenho?
- Qual é o nível de eficiência produtiva por máquina?
- Quais equipamentos concentram maior volume de defeitos?
- Como analisar indicadores como eficiência, scrap, disponibilidade, qualidade e OEE?
- Como estruturar dados industriais em um banco relacional para posterior análise?
- Como transformar dados operacionais em visualizações úteis para tomada de decisão?

A solução entrega valor ao estruturar um fluxo técnico reutilizável para análise industrial, combinando geração de dados, modelagem em banco SQL, cálculo de indicadores e visualização de resultados.

---

## 🧠 Tecnologias Utilizadas

| Tecnologia | Utilização no Projeto |
|---|---|
| Python | Geração de datasets, carga de dados, conexão com banco e análise de dados |
| Pandas | Manipulação, leitura e tratamento de dados em CSV e SQL |
| NumPy | Geração de dados simulados e operações numéricas |
| SQL | Criação de banco, tabelas, consultas analíticas, cálculo de KPIs e views |
| SQL Server | Banco de dados relacional utilizado para armazenar e consultar dados industriais |
| SQLAlchemy | Criação da conexão entre Python e SQL Server |
| PyODBC | Driver de conexão com SQL Server |
| Jupyter Notebook | Desenvolvimento das análises, testes de conexão e visualizações |
| Matplotlib | Criação de gráficos e exportação de visualizações |
| Seaborn | Criação de heatmaps, boxplots e matriz de correlação |
| Plotly | Dependência listada no projeto para visualizações, porém uso direto não identificado nos notebooks analisados |

---

## 🗂️ Estrutura do Projeto

```text
01_industrial_analytics_platform/
│
├── data/
│   ├── processed/
│   └── raw/
│       ├── defeitos.csv
│       ├── downtime.csv
│       ├── maquinas.csv
│       ├── operadores.csv
│       ├── producao.csv
│       └── turnos.csv
│
├── database/
│   └── sql_server/
│       └── IndustrialAnalyticsDB/
│           ├── .vscode/
│           │   └── tasks.json
│           └── IndustrialAnalyticsDB.sqlproj
│
├── notebooks/
│   ├── 01_sql_connection.ipynb
│   ├── 02_kpi_analysis.ipynb
│   └── 03_visualizations.ipynb
│
├── outputs/
│   ├── charts/
│   │   ├── boxplot_operadores.png
│   │   ├── correlation_heatmap.png
│   │   ├── heatmap_kpis_maquinas.png
│   │   ├── pareto_defeitos.png
│   │   └── serie_temporal_producao.png
│   └── reports/
│
├── scripts/
│   └── load_data.py
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_insert_data.sql
│   ├── 04_test_counts.sql
│   ├── 05_analysis_queries.sql
│   ├── 06_kpi_oee.sql
│   ├── 07_ranking_maquinas.sql
│   ├── 08_final_views.sql
│   ├── data_dictionary.md
│   ├── modelo_banco.txt
│   └── teste.sql
│
├── src/
│   ├── __init__.py
│   ├── database_connection.py
│   └── generate_dataset.py
│
└── requirements.txt
```

### Sugestão de organização futura

A estrutura atual já está bem organizada. Como melhoria futura, recomenda-se remover arquivos de cache e adicionar arquivos de documentação e configuração para publicação no GitHub:

```text
01_industrial_analytics_platform/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── database/
│
├── notebooks/
│
├── outputs/
│   ├── charts/
│   └── reports/
│
├── scripts/
│
├── sql/
│
├── src/
│
├── README.md
├── requirements.txt
├── .gitignore
└── LICENSE
```

---

## ⚙️ Como Executar o Projeto

### Pré-requisitos

Para executar o projeto localmente, é recomendado ter instalado:

- Python 3.x;
- SQL Server ou SQL Server LocalDB;
- ODBC Driver 17 for SQL Server;
- Jupyter Notebook;
- Git.

O projeto utiliza conexão local com SQL Server por meio de:

```text
(localdb)\MSSQLLocalDB
```

A configuração de conexão está localizada em:

```text
src/database_connection.py
scripts/load_data.py
```

---

### 1. Clonar o repositório

```bash
git clone [link-do-repositorio]
cd 01_industrial_analytics_platform
```

---

### 2. Criar e ativar o ambiente virtual

No Windows:

```bash
python -m venv venv
venv\Scripts\activate
```

No Linux/Mac:

```bash
python -m venv venv
source venv/bin/activate
```

---

### 3. Instalar as dependências

```bash
pip install -r requirements.txt
```

---

### 4. Criar o banco de dados no SQL Server

Execute os scripts SQL na seguinte ordem:

```text
sql/01_create_database.sql
sql/02_create_tables.sql
```

Esses scripts criam o banco `IndustrialAnalyticsDB` e suas tabelas principais:

- `maquinas`;
- `operadores`;
- `turnos`;
- `producao`;
- `defeitos`;
- `downtime`.

---

### 5. Gerar os datasets, se necessário

Os arquivos CSV já estão disponíveis em `data/raw/`. Caso seja necessário gerar novamente os dados simulados, execute:

```bash
python src/generate_dataset.py
```

Esse script gera arquivos CSV com dados de máquinas, operadores, turnos, produção, defeitos e downtime.

---

### 6. Carregar os dados no SQL Server

Após criar o banco e as tabelas, execute o script de carga:

```bash
python scripts/load_data.py
```

Esse script realiza a carga dos arquivos CSV da pasta `data/raw/` para as tabelas do banco SQL Server.

---

### 7. Executar as análises

Abra o Jupyter Notebook:

```bash
jupyter notebook
```

Execute os notebooks na seguinte ordem:

```text
notebooks/01_sql_connection.ipynb
notebooks/02_kpi_analysis.ipynb
notebooks/03_visualizations.ipynb
```

---

## 📊 Funcionalidades ou Análises Realizadas

O projeto contempla as seguintes funcionalidades e análises:

- Geração de dados simulados para ambiente industrial;
- Estruturação de datasets de produção, defeitos, paradas, máquinas, operadores e turnos;
- Criação de banco de dados relacional no SQL Server;
- Criação de tabelas com relacionamentos entre entidades industriais;
- Carga de dados CSV para SQL Server via Python;
- Consulta de dados industriais por meio de SQL;
- Criação de indicadores operacionais;
- Cálculo de eficiência produtiva;
- Cálculo de percentual de scrap;
- Cálculo de disponibilidade;
- Cálculo de qualidade;
- Cálculo de OEE;
- Ranking de máquinas por desempenho;
- Criação de view analítica `vw_industrial_kpis`;
- Análise de KPIs em Jupyter Notebook;
- Geração de gráficos para análise visual;
- Exportação de visualizações para a pasta `outputs/charts/`.

---

## 📈 Resultados e Insights

O projeto permite estruturar uma visão analítica sobre dados industriais, facilitando a interpretação do desempenho produtivo por máquina, operador, turno e tipo de ocorrência.

Entre os principais resultados gerados pelo projeto, destacam-se:

- Organização dos dados industriais em um banco relacional;
- Criação de uma base analítica para cálculo de KPIs;
- Construção de indicadores de eficiência, scrap, disponibilidade, qualidade e OEE;
- Identificação de máquinas com maior concentração de defeitos;
- Geração de ranking de desempenho de máquinas;
- Visualização da produção ao longo do tempo;
- Análise de correlação entre variáveis produtivas e indicadores;
- Apoio à tomada de decisão em contextos de qualidade, produção e melhoria contínua.

O projeto contribui para demonstrar um fluxo completo de analytics industrial, conectando dados operacionais, banco SQL, análise em Python e visualizações para geração de insights.

---

## 🖼️ Visualizações

O projeto possui visualizações exportadas na pasta `outputs/charts/`.

### Pareto de Defeitos

```markdown
![Pareto de Defeitos](./outputs/charts/pareto_defeitos.png)
```

![Pareto de Defeitos](./outputs/charts/pareto_defeitos.png)

### Heatmap de KPIs por Máquina

```markdown
![Heatmap de KPIs por Máquina](./outputs/charts/heatmap_kpis_maquinas.png)
```

![Heatmap de KPIs por Máquina](./outputs/charts/heatmap_kpis_maquinas.png)

### Série Temporal de Produção

```markdown
![Série Temporal de Produção](./outputs/charts/serie_temporal_producao.png)
```

![Série Temporal de Produção](./outputs/charts/serie_temporal_producao.png)

### Boxplot de Eficiência por Operador

```markdown
![Boxplot de Eficiência por Operador](./outputs/charts/boxplot_operadores.png)
```

![Boxplot de Eficiência por Operador](./outputs/charts/boxplot_operadores.png)

### Matriz de Correlação dos KPIs Industriais

```markdown
![Matriz de Correlação](./outputs/charts/correlation_heatmap.png)
```

![Matriz de Correlação](./outputs/charts/correlation_heatmap.png)

---

## 🚀 Aprendizados

Este projeto desenvolve e demonstra aprendizados importantes em:

- Organização de projetos de dados para portfólio;
- Modelagem de dados industriais em banco relacional;
- Criação e manipulação de datasets com Python;
- Integração entre Python e SQL Server;
- Uso de SQL para análise de dados operacionais;
- Construção de KPIs industriais;
- Cálculo de OEE, eficiência, disponibilidade, qualidade e scrap;
- Desenvolvimento de análises em Jupyter Notebook;
- Criação de visualizações com Matplotlib e Seaborn;
- Estruturação de um fluxo analítico reutilizável;
- Aplicação de conceitos de analytics em contexto industrial.

---

## 🔄 Próximos Passos

Possíveis melhorias futuras para o projeto:

- Criar arquivo `.gitignore`;
- Adicionar arquivo `LICENSE`;
- Remover a pasta `__pycache__/` do versionamento;
- Criar um relatório final na pasta `outputs/reports/`;
- Criar dashboards interativos com Power BI, Streamlit ou Plotly;
- Adicionar documentação mais detalhada sobre a ordem de execução dos scripts;
- Criar testes para validar carga de dados e cálculos de KPIs;
- Adicionar tratamento de erros nos scripts de conexão e carga;
- Parametrizar a conexão com banco usando variáveis de ambiente;
- Criar pipeline automatizado para geração, carga e análise dos dados;
- Adicionar novas análises por turno, setor, operador e tipo de parada;
- Criar uma camada de dados processados na pasta `data/processed/`;
- Publicar os principais gráficos em uma pasta de apresentação do projeto.

---

## 🤝 Contribuições

Contribuições são bem-vindas.

Para contribuir:

1. Faça um fork do projeto;

2. Crie uma branch para sua melhoria:

```bash
git checkout -b minha-melhoria
```

3. Faça o commit das alterações:

```bash
git commit -m "feat: melhoria no projeto"
```

4. Envie para o repositório:

```bash
git push origin minha-melhoria
```

5. Abra um Pull Request.

---

## 📄 Licença

Licença ainda não definida.

---

## 👤 Autor

**Kassem Mahmoud Hamdoun**  
Estudante de Engenharia de Controle e Automação | Dados, Analytics, Automação e Melhoria Contínua  

📧 Email: [kassem.m.hamdoun@gmail.com](mailto:kassem.m.hamdoun@gmail.com)  
🔗 LinkedIn: [linkedin.com/in/kassem-mahmoud](https://www.linkedin.com/in/kassem-mahmoud/)  
💻 GitHub: [github.com/kassemmoud](https://github.com/kassemmoud)