
# Projeto Data Science — Brasileirão | Grupo 10

## Objetivo

Analisar a vantagem dos times mandantes e investigar a relação entre posse de bola, finalizações e resultados das partidas do Campeonato Brasileiro entre 2003 e 2024.

## Fontes de dados

- [Brasileirao Dataset — GitHub](https://github.com/adaoduque/Brasileirao_Dataset)
- [Wikipédia — Brasileirão Série A 2024](https://pt.wikipedia.org/wiki/Campeonato_Brasileiro_de_Futebol_de_2024_-_S%C3%A9rie_A)

## CP1 — Extração e integração

- Extração e limpeza dos dados.
- Padronização das chaves.
- Integração e validação das tabelas.
- Utilização de operações de junção.
- Exportação dos dados tratados.

## CP2 — Banco SQLite e consultas SQL

- Criação do banco SQLite.
- Carregamento de quatro tabelas.
- Definição dos tipos de dados e índices únicos.
- Execução de consultas SQL comentadas.

## CP3 — Análise exploratória e visualização

- Ampliação das consultas SQL.
- Utilização de JOIN, GROUP BY, HAVING, CASE WHEN, CTE e funções de janela.
- Criação da VIEW `vw_eda`.
- Validação dos resultados SQL com Pandas.
- Formulação de cinco hipóteses de pesquisa.
- Análise univariada e bivariada.
- Análise temporal da vantagem dos mandantes.
- Desenvolvimento de gráficos e painel analítico.
- Revisão da cobertura dos dados de finalizações.

## Dados processados

| Tabela | Registros |
|---|---:|
| Partidas | 8.785 |
| Estatísticas | 17.570 |
| Clubes de 2024 | 20 |
| Participações | 17.570 |

## Hipóteses e resultados

| Hipótese | Evidência | Situação |
|---|---|---|
| H1 — Mandantes vencem mais | 49,62% contra 23,96% | Confirmada |
| H2 — A vantagem dos mandantes diminuiu | 27,35 contra 23,38 pontos percentuais | Confirmada |
| H3 — Vencedores possuem maior posse de bola | 48,54% contra 51,46% | Refutada |
| H4 — Vencedores apresentam mais chutes no alvo | 4,12 contra 2,73 | Confirmada |
| H5 — Vencedores apresentam maior precisão | 30,88% contra 22,34% | Confirmada |

As classificações são descritivas e provisórias, não representando testes de significância estatística.

## Público-alvo

Comissões técnicas, treinadores e analistas de desempenho de clubes de futebol.

## Big Idea

A vantagem de jogar em casa é relevante, mas possuir mais a bola não garante a vitória. Os resultados sugerem que as comissões técnicas devem priorizar a qualidade e a precisão das finalizações, além do controle da posse de bola.

## Painel de resultados

![Painel analítico da CP3](figuras/painel_cp3.png)

## Análise revisada das finalizações

![Finalizações revisadas](figuras/finalizacoes_revisadas.png)

A análise de 3.410 partidas com dados de posse disponíveis para ambos os clubes mostrou que os vencedores apresentam aproximadamente 51% mais chutes no alvo que os perdedores.

## Limitações

- A disponibilidade das estatísticas varia ao longo dos anos.
- A análise revisada de finalizações utiliza 6.820 registros, correspondentes a 3.410 partidas.
- Registros históricos incompletos podem influenciar os resultados.
- Os dados de clubes e estádios da Wikipédia correspondem a 2024.
- As associações identificadas não comprovam causalidade.

## Estrutura do projeto

```text
projeto-grupo10/
├── dados/
│   ├── brutos/
│   ├── tratados/
│   └── projeto.db
├── notebooks/
│   ├── 01_extracao_integracao.ipynb
│   ├── 02_etl_sql.ipynb
│   └── 03_eda_visualizacao.ipynb
├── sql/
│   └── consultas.sql
├── figuras/
│   ├── finalizacoes_revisadas.png
│   ├── grafico_1.png
│   ├── grafico_2.png
│   ├── grafico_3.png
│   └── painel_cp3.png
└── README.md
```

## Como executar

1. Abra o notebook `01_extracao_integracao.ipynb` no Google Colab.
2. Execute todas as células e baixe os dados tratados.
3. Abra o notebook `02_etl_sql.ipynb`.
4. Disponibilize os dados tratados e execute todas as células.
5. Baixe o banco `projeto.db` gerado.
6. Abra o notebook `03_eda_visualizacao.ipynb`.
7. Carregue o banco SQLite no ambiente do Colab.
8. Execute todas as células.
9. Baixe os gráficos gerados.

## Tecnologias

- Python
- Pandas
- NumPy
- SQLite
- SQL
- Matplotlib
- Seaborn
- Google Colab
- GitHub

## Vídeo do Pitch — Apresentação Final

[Assista à apresentação do Grupo 10 no YouTube](https://youtu.be/MsLRAXkxIro)

[![Vídeo do Pitch](https://img.youtube.com/vi/MsLRAXkxIro/hqdefault.jpg)](https://youtu.be/MsLRAXkxIro)

## Integrantes

- Augusto Mendes Martins Schaiblich
- Gustavo Vitor dos Reis
- Juliann Costa Nascimento
- João Marcelo Gomes Pereira Pinto
- Jorge Henrique Hajjar Farah Pereira

