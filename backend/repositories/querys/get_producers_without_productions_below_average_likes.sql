SELECT DISTINCT PR.*
FROM PRODUTORA PR
JOIN PRODUCAOPRODUTORA PP
    ON PP.id_produtora = PR.id_produtora
WHERE NOT EXISTS (
    SELECT *
    FROM PRODUCAOPRODUTORA PP
    WHERE PP.id_produtora = PR.id_produtora
        AND PP.id_producao IN (
            SELECT P.id_producao
            FROM PRODUCAO P
            WHERE P.curtidas < (
                SELECT AVG(curtidas)
                FROM PRODUCAO
            )
        )
);
