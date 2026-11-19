SELECT DISTINCT P.*
FROM PRODUCAO P
JOIN PRODUCAOGENERO PG
    ON PG.id_producao = P.id_producao
WHERE PG.nome_genero IN (
    SELECT PG.nome_genero
    FROM PRODUCAO P
    JOIN ViewConteudoPorProducao V
        ON V.id_producao = P.id_producao
    JOIN PERFILCONTEUDO PC
        ON PC.id_conteudo = V.id_conteudo
    JOIN PRODUCAOGENERO PG
        ON PG.id_producao = P.id_producao
    WHERE PC.id_perfil = %s
    GROUP BY PG.nome_genero
    HAVING COUNT(*) >= ALL (
        SELECT COUNT(*)
        FROM PRODUCAO P
        JOIN ViewConteudoPorProducao V
            ON V.id_producao = P.id_producao
        JOIN PERFILCONTEUDO PC
            ON PC.id_conteudo = V.id_conteudo
        JOIN PRODUCAOGENERO PG
            ON PG.id_producao = P.id_producao
        WHERE PC.id_perfil = %s
        GROUP BY PG.nome_genero
    )
);
