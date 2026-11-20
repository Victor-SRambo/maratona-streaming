SELECT P.*
FROM PRODUCAO P
JOIN SERIE S
    ON P.id_producao = S.id_producao
JOIN TEMPORADA T
    ON T.id_producao = S.id_producao
JOIN CONTEUDO C
    ON C.id_temporada = T.id_temporada
GROUP BY P.id_producao
HAVING MAX(C.duracao_minutos) < 30;
