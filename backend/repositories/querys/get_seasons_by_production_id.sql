SELECT T.*
FROM Temporada T
WHERE T.id_producao = %s
ORDER BY T.numero_temporada;
