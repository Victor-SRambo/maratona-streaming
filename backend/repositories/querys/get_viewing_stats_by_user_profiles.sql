SELECT
    PF.id_perfil,
    PF.nome_perfil,
    COUNT(PC.id_conteudo) AS num_visualizacoes,
    COUNT(DISTINCT PC.id_conteudo) AS conteudos_distintos,
    COALESCE(SUM(PC.tempo_assistido), 0) AS tempo_total_assistido
FROM USUARIO U
JOIN PERFIL PF
    ON PF.id_usuario = U.id_usuario
LEFT JOIN PERFILCONTEUDO PC
    ON PC.id_perfil = PF.id_perfil
WHERE U.id_usuario = %s
GROUP BY
    PF.id_perfil,
    PF.nome_perfil
ORDER BY tempo_total_assistido DESC;
