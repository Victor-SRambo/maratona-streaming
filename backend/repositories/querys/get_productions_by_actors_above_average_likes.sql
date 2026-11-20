SELECT P.*, A.*
FROM PRODUCAO P
JOIN PRODUCAOATOR PA
    ON P.id_producao = PA.id_producao
JOIN ATOR A
    ON A.id_ator = PA.id_ator
WHERE PA.id_ator IN (
    SELECT PA.id_ator
    FROM PRODUCAOATOR PA
    JOIN PRODUCAO P
        ON P.id_producao = PA.id_producao
    GROUP BY PA.id_ator
    HAVING AVG(P.curtidas) > (
        SELECT AVG(curtidas)
        FROM PRODUCAO
    )
);
