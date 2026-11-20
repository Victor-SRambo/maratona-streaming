SELECT
    P.*, COUNT(V.id_conteudo) AS num_visualizacoes
FROM PRODUCAO P
JOIN ViewConteudoPorProducao V
    ON V.id_producao = P.id_producao
JOIN PERFILCONTEUDO PC
    ON PC.id_conteudo = V.id_conteudo
WHERE P.id_producao NOT IN (
    SELECT V.id_producao
    FROM ViewConteudoPorProducao V
    JOIN PERFILCONTEUDO PC
        ON PC.id_conteudo = V.id_conteudo
    JOIN PERFIL PF
        ON PF.id_perfil = PC.id_perfil
    WHERE PF.id_usuario = %s
)
GROUP BY
    P.id_producao
ORDER BY num_visualizacoes DESC
LIMIT 10;
