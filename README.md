# Projeto Data Science — Brasileirão | Grupo 10

## Objetivo

Analisar a vantagem dos times mandantes e investigar a influência da posse de bola e das finalizações nos resultados das partidas do Campeonato Brasileiro.

## Fontes de dados

- [Brasileirao Dataset — GitHub](https://github.com/adaoduque/Brasileirao_Dataset)
- [Wikipédia — Brasileirão Série A 2024](https://pt.wikipedia.org/wiki/Campeonato_Brasileiro_de_Futebol_de_2024_-_S%C3%A9rie_A)

## CP1 — Extração e integração

- Extração e limpeza dos dados.
- Padronização das chaves.
- Integração e validação das tabelas.
- Exportação dos dados tratados.

## CP2 — Banco SQLite e consultas SQL

- Criação do banco SQLite.
- Carregamento de quatro tabelas.
- Definição dos tipos de dados e índices únicos.
- Execução de consultas SQL comentadas.

## Dados processados

| Tabela | Registros |
|---|---:|
| Partidas | 8.785 |
| Estatísticas | 17.570 |
| Clubes | 20 |
| Participações | 17.570 |

## Como executar

1. Abra o notebook `01_extracao_integracao.ipynb` no Google Colab.
2. Execute todas as células e baixe os dados tratados.
3. Abra o notebook `02_etl_sql.ipynb`.
4. Disponibilize os dados tratados e execute todas as células.

## Tecnologias

Python, Pandas, NumPy, SQLite, SQL, Google Colab e GitHub.

## Integrantes

- Augusto Mendes Martins Schaiblich
- Gustavo Vitor dos Reis
- Juliann Costa Nascimento
- João Marcelo.
