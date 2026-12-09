DROP VIEW IF EXISTS vw_eda;
CREATE VIEW vw_eda AS SELECT p.partida_id, substr(p.data_partida,1,4) AS ano, a.clube_padronizado, a.lado, CASE WHEN a.clube_padronizado=p.mandante_padronizado THEN p.mandante_Placar ELSE p.visitante_Placar END AS gols, CASE WHEN a.clube_padronizado=p.mandante_padronizado THEN p.visitante_Placar ELSE p.mandante_Placar END AS gols_adversario, e.posse_de_bola AS posse, e.chutes, e.chutes_no_alvo, 100.0*e.chutes_no_alvo/NULLIF(e.chutes,0) AS precisao FROM participacoes a JOIN partidas p ON a.partida_id=p.partida_id LEFT JOIN estatisticas e ON a.partida_id=e.partida_id AND a.clube_padronizado=e.clube_padronizado;

-- Partidas por ano (função de texto)
SELECT substr(data_partida,1,4) ano, COUNT(*) partidas FROM partidas GROUP BY ano ORDER BY ano;

-- Resultados por mando (CASE WHEN)
SELECT lado, COUNT(*) jogos, AVG(CASE WHEN gols>gols_adversario THEN 100.0 ELSE 0 END) pct_vitorias FROM vw_eda WHERE gols IS NOT NULL AND gols_adversario IS NOT NULL GROUP BY lado;

-- Clubes com pelo menos 100 participações (HAVING)
SELECT clube_padronizado, COUNT(*) jogos FROM vw_eda GROUP BY clube_padronizado HAVING COUNT(*)>=100 ORDER BY jogos DESC;

-- Posse por resultado
SELECT CASE WHEN gols>gols_adversario THEN 'Vitória' WHEN gols=gols_adversario THEN 'Empate' ELSE 'Derrota' END resultado, COUNT(*) n, AVG(posse) media FROM vw_eda WHERE posse IS NOT NULL AND gols IS NOT NULL AND gols_adversario IS NOT NULL GROUP BY resultado;

-- JOIN de três tabelas: estádio de referência em 2024
SELECT p.partida_id,p.mandante_padronizado,e.chutes,c.estadio_wikipedia FROM partidas p JOIN estatisticas e ON p.partida_id=e.partida_id AND p.mandante_padronizado=e.clube_padronizado JOIN clubes c ON c.clube_padronizado=p.mandante_padronizado WHERE substr(p.data_partida,1,4)='2024' LIMIT 20;

-- Qualidade: chaves sem par e posse ausente
SELECT COUNT(*) registros, SUM(p.partida_id IS NULL) sem_partida, SUM(e.posse_de_bola IS NULL) posse_ausente FROM estatisticas e LEFT JOIN partidas p ON e.partida_id=p.partida_id;

-- CTE: finalizações médias por resultado
WITH base AS (SELECT *, CASE WHEN gols>gols_adversario THEN 'Vitória' WHEN gols=gols_adversario THEN 'Empate' ELSE 'Derrota' END resultado FROM vw_eda WHERE gols IS NOT NULL AND gols_adversario IS NOT NULL) SELECT resultado, COUNT(chutes_no_alvo) n, AVG(chutes_no_alvo) media FROM base GROUP BY resultado;

-- Janela: evolução anual da vantagem do mandante
WITH anual AS (SELECT ano, AVG(CASE WHEN gols>gols_adversario THEN 100.0 ELSE 0 END) pct FROM vw_eda WHERE LOWER(lado)='mandante' AND gols IS NOT NULL AND gols_adversario IS NOT NULL GROUP BY ano) SELECT ano,pct,pct-LAG(pct) OVER(ORDER BY ano) variacao_pp FROM anual;