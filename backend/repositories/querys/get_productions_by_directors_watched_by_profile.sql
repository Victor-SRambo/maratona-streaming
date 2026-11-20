SELECT DISTINCT P.*, D.*
FROM PRODUCAO P
JOIN PRODUCAODIRETOR PD
    ON PD.id_producao = P.id_producao
JOIN DIRETOR D
    ON D.id_diretor = PD.id_diretor
WHERE PD.id_diretor IN (
    SELECT PD.id_diretor
    FROM PRODUCAO P
    JOIN ViewConteudoPorProducao V
        ON V.id_producao = P.id_producao
    JOIN PERFILCONTEUDO PC
        ON PC.id_conteudo = V.id_conteudo
    JOIN PRODUCAODIRETOR PD
        ON PD.id_producao = P.id_producao
    WHERE PC.id_perfil = %s
);
