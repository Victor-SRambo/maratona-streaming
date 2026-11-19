SELECT
    P.*, COUNT(V.id_conteudo) AS num_visualizacoes
FROM PRODUCAO P
JOIN FILME F
    ON F.id_producao = P.id_producao
JOIN ViewConteudoPorProducao V
    ON V.id_producao = F.id_producao
JOIN PERFILCONTEUDO PC
    ON PC.id_conteudo = V.id_conteudo
GROUP BY
    P.id_producao
ORDER BY num_visualizacoes DESC, P.id_producao ASC
LIMIT 10;