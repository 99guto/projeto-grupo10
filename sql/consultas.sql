-- Partidas por ano civil
SELECT substr(data_partida,1,4) AS ano, COUNT(*) AS partidas FROM partidas GROUP BY ano ORDER BY ano;

-- Percentual de vitórias do mandante
SELECT COUNT(*) AS partidas, ROUND(100.0*AVG(CASE WHEN mandante_Placar > visitante_Placar THEN 1.0 ELSE 0.0 END),2) AS pct_vitorias FROM partidas WHERE mandante_Placar IS NOT NULL AND visitante_Placar IS NOT NULL;

-- Posse média por resultado do mandante
SELECT CASE WHEN p.mandante_Placar>p.visitante_Placar THEN 'Vitória' WHEN p.mandante_Placar=p.visitante_Placar THEN 'Empate' ELSE 'Derrota' END AS resultado, COUNT(*) AS jogos, AVG(m.posse_de_bola) AS posse_media FROM partidas p JOIN estatisticas m ON p.partida_id=m.partida_id AND p.mandante_padronizado=m.clube_padronizado JOIN estatisticas v ON p.partida_id=v.partida_id AND p.visitante_padronizado=v.clube_padronizado WHERE m.posse_de_bola IS NOT NULL AND v.posse_de_bola IS NOT NULL GROUP BY resultado;

-- Finalizações médias por resultado do mandante (jogos com posse registrada)
SELECT CASE WHEN p.mandante_Placar>p.visitante_Placar THEN 'Vitória' WHEN p.mandante_Placar=p.visitante_Placar THEN 'Empate' ELSE 'Derrota' END AS resultado, COUNT(*) AS jogos, AVG(m.chutes) AS chutes_media FROM partidas p JOIN estatisticas m ON p.partida_id=m.partida_id AND p.mandante_padronizado=m.clube_padronizado JOIN estatisticas v ON p.partida_id=v.partida_id AND p.visitante_padronizado=v.clube_padronizado WHERE m.posse_de_bola IS NOT NULL AND v.posse_de_bola IS NOT NULL GROUP BY resultado;

-- JOIN de três tabelas: jogos de 2024, estatísticas do mandante e estádio de referência
SELECT p.partida_id,p.data_partida,p.mandante_padronizado,e.chutes,c.estadio_wikipedia FROM partidas p JOIN estatisticas e ON p.partida_id=e.partida_id AND p.mandante_padronizado=e.clube_padronizado JOIN clubes c ON p.mandante_padronizado=c.clube_padronizado WHERE substr(p.data_partida,1,4)='2024' ORDER BY p.data_partida LIMIT 20;

-- Qualidade: estatísticas sem partida correspondente e posse ausente
SELECT COUNT(*) AS registros, SUM(CASE WHEN p.partida_id IS NULL THEN 1 ELSE 0 END) AS sem_partida, SUM(CASE WHEN e.posse_de_bola IS NULL THEN 1 ELSE 0 END) AS posse_ausente FROM estatisticas e LEFT JOIN partidas p ON e.partida_id=p.partida_id;
