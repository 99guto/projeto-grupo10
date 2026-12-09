# Dicionário de dados — Brasileirão | Grupo 10

Banco SQLite `dados/projeto.db`. Esquema e contagens conferidos diretamente no banco. Tipos da visão sem declaração explícita são indicados como derivados.

## `partidas`
Uma linha por partida. Fonte: Brasileirão Dataset. com enriquecimento da Wikipédia de 2024. Registros: 8.785.

| Campo | Tipo SQLite | Descrição | Nulos |
|---|---|---|---:|
| `ID` | INTEGER | Identificador original | 0 |
| `rodata` | INTEGER | Rodada | 0 |
| `data` | TEXT | Data original | 0 |
| `hora` | TEXT | Horário original | 0 |
| `mandante` | TEXT | Clube mandante original | 0 |
| `visitante` | TEXT | Clube visitante original | 0 |
| `formacao_mandante` | TEXT | Formação tática mandante | 4975 |
| `formacao_visitante` | TEXT | Formação tática visitante | 4975 |
| `tecnico_mandante` | TEXT | Treinador mandante | 4610 |
| `tecnico_visitante` | TEXT | Treinador visitante | 4610 |
| `vencedor` | TEXT | Resultado original | 0 |
| `arena` | TEXT | Local original da partida | 0 |
| `mandante_Placar` | INTEGER | Gols do mandante | 0 |
| `visitante_Placar` | INTEGER | Gols do visitante | 0 |
| `mandante_Estado` | TEXT | UF do mandante | 0 |
| `visitante_Estado` | TEXT | UF do visitante | 0 |
| `partida_id` | TEXT | Identificador padronizado único | 0 |
| `mandante_padronizado` | TEXT | Chave do mandante | 0 |
| `visitante_padronizado` | TEXT | Chave do visitante | 0 |
| `data_partida` | TEXT | Data normalizada AAAA-MM-DD | 0 |
| `estadio_wikipedia` | TEXT | Estádio associado ao clube na dimensão de 2024, não necessariamente local histórico | 2806 |

## `estatisticas`
Uma linha por clube e partida. Fonte: Brasileirão Dataset. Registros: 17.570.

| Campo | Tipo SQLite | Descrição | Nulos |
|---|---|---|---:|
| `partida_id` | TEXT | Identificador da partida | 0 |
| `clube_padronizado` | TEXT | Chave do clube | 0 |
| `chutes` | REAL | Total de chutes | 0 |
| `chutes_no_alvo` | REAL | Chutes no alvo | 0 |
| `posse_de_bola` | REAL | Posse de bola (%) | 10750 |
| `passes` | REAL | Quantidade de passes | 0 |
| `precisao_passes` | REAL | Precisão dos passes (%) | 13058 |
| `faltas` | REAL | Quantidade de faltas | 0 |
| `cartao_amarelo` | REAL | Cartões amarelos | 0 |
| `cartao_vermelho` | REAL | Cartões vermelhos | 0 |
| `impedimentos` | REAL | Quantidade de impedimentos | 0 |
| `escanteios` | REAL | Quantidade de escanteios | 0 |

## `clubes`
Uma linha por clube da Série A de 2024. Fonte: Wikipédia. Registros: 20.

| Campo | Tipo SQLite | Descrição | Nulos |
|---|---|---|---:|
| `clube_wikipedia` | TEXT | Nome original do clube | 0 |
| `estadio_wikipedia` | TEXT | Estádio associado em 2024 | 0 |
| `clube_padronizado` | TEXT | Chave única do clube | 0 |

## `participacoes`
Uma linha por clube participante de cada partida. derivada de partidas. Registros: 17.570.

| Campo | Tipo SQLite | Descrição | Nulos |
|---|---|---|---:|
| `partida_id` | TEXT | Identificador da partida | 0 |
| `clube_padronizado` | TEXT | Chave do clube | 0 |
| `lado` | TEXT | Mandante ou visitante | 0 |

## `vw_eda`
Visão analítica: JOIN de participacoes e partidas e LEFT JOIN de estatisticas. Registros: 17.570.

| Campo | Tipo SQLite | Descrição | Nulos |
|---|---|---|---:|
| `partida_id` | TEXT | Identificador da partida | 0 |
| `ano` | Derivado | Ano civil extraído da data | 0 |
| `clube_padronizado` | TEXT | Chave do clube | 0 |
| `lado` | TEXT | Mandante ou visitante | 0 |
| `gols` | Derivado | Gols do clube | 0 |
| `gols_adversario` | Derivado | Gols do adversário | 0 |
| `posse` | REAL | Posse de bola (%) | 10750 |
| `chutes` | REAL | Total de chutes | 0 |
| `chutes_no_alvo` | REAL | Chutes no alvo | 0 |
| `precisao` | Derivado | 100 × chutes no alvo / chutes; nulo se denominador zero ou ausente | 10750 |

## Chaves e relacionamentos
- `partidas`: índice único em `partida_id`.
- `estatisticas` e `participacoes`: índices únicos em (`partida_id`, `clube_padronizado`).
- `clubes`: índice único em `clube_padronizado`.
- Relacionamentos lógicos por identificador da partida e chave do clube; não são restrições FOREIGN KEY declaradas.
- A dimensão de clubes cobre somente 2024; clubes históricos sem correspondência são preservados.

## Qualidade e limitações
- Nulos representam valores ausentes; zeros históricos de estatísticas podem representar ausência de registro, não necessariamente eventos inexistentes.
- A análise revisada utiliza partidas com posse registrada para ambos os clubes como critério de cobertura, sem garantir completude de todas as estatísticas.
- O ano da visão é civil, não necessariamente a edição do campeonato.

## Fontes
- https://github.com/adaoduque/Brasileirao_Dataset
- https://pt.wikipedia.org/wiki/Campeonato_Brasileiro_de_Futebol_de_2024_-_S%C3%A9rie_A
