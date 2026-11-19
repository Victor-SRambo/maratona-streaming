SELECT C.*
FROM Conteudo C
JOIN Temporada T ON T.id_temporada = C.id_temporada
WHERE T.id_producao = %s
    AND T.numero_temporada = %s
ORDER BY C.numero_episodio;
