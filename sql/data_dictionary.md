# Data Dictionary — Industrial Analytics Platform

## maquinas

| Coluna | Descrição |
|---|---|
| id_maquina | Identificador único da máquina |
| nome_maquina | Nome da máquina |
| setor | Setor produtivo |
| tipo_maquina | Tipo/equipamento |
| capacidade_hora | Capacidade teórica por hora |
| data_instalacao | Data de instalação |
| status_maquina | Status operacional |

## operadores

| Coluna | Descrição |
|---|---|
| id_operador | Identificador único do operador |
| nome_operador | Nome do operador |
| turno | Turno padrão |
| nivel_experiencia | Nível de experiência |
| data_admissao | Data de admissão |

## turnos

| Coluna | Descrição |
|---|---|
| id_turno | Identificador único do turno |
| nome_turno | Nome do turno |
| hora_inicio | Horário de início |
| hora_fim | Horário de fim |

## producao

| Coluna | Descrição |
|---|---|
| id_producao | Identificador do registro de produção |
| data | Data da produção |
| id_maquina | Máquina utilizada |
| id_operador | Operador responsável |
| id_turno | Turno da produção |
| quantidade_produzida | Total produzido |
| quantidade_planejada | Meta planejada |
| tempo_operacao_min | Tempo em operação, em minutos |

## defeitos

| Coluna | Descrição |
|---|---|
| id_defeito | Identificador do defeito |
| data | Data do defeito |
| id_producao | Produção relacionada |
| tipo_defeito | Tipo de defeito |
| quantidade_defeitos | Quantidade de defeitos |
| severidade | Severidade do defeito |

## downtime

| Coluna | Descrição |
|---|---|
| id_downtime | Identificador da parada |
| data | Data da parada |
| id_maquina | Máquina parada |
| motivo_parada | Motivo da parada |
| tempo_parada_min | Tempo parado em minutos |
| tipo_parada | Planejada ou não planejada |

## vw_industrial_kpis

View analítica final usada no Python.

| KPI | Fórmula |
|---|---|
| eficiencia_percentual | quantidade_produzida / quantidade_planejada * 100 |
| scrap_percentual | defeitos / quantidade_produzida * 100 |
| disponibilidade_percentual | tempo_operacao_min / 480 * 100 |
| qualidade_percentual | peças boas / peças produzidas * 100 |
| oee_percentual | disponibilidade × eficiência × qualidade |