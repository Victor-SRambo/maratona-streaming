SELECT C.*
FROM Filme F
JOIN Conteudo C ON C.id_producao = F.id_producao
WHERE F.id_producao = %s;
