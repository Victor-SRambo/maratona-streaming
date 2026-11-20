SELECT
    P.*,
    COUNT(DISTINCT T.id_temporada) AS num_temporadas,
    COUNT(C.id_conteudo) AS num_episodios
FROM PRODUCAO P
JOIN SERIE S
    ON S.id_producao = P.id_producao
JOIN TEMPORADA T
    ON T.id_producao = S.id_producao
JOIN CONTEUDO C
    ON C.id_temporada = T.id_temporada
WHERE P.tipo_producao = 'Serie'
GROUP BY
    P.id_producao
HAVING COUNT(DISTINCT T.id_temporada) >= 2
    AND COUNT(C.id_conteudo) >= 10
ORDER BY num_episodios DESC
LIMIT 10;
