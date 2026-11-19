-- VIEW - ViewConteudoPorProducao
-- Liga cada conteudo (episodio ou filme) a sua producao.
-- Teste: filme 1 com 1 conteudo, serie 2 com 3 episodios em 2 temporadas, serie 3 sem episodios (nao aparece).

CREATE VIEW ViewConteudoPorProducao AS
SELECT
    P.id_producao,
    C.id_conteudo,
    C.id_temporada,
    C.numero_episodio,
    C.nome_conteudo,
    C.duracao_minutos
FROM PRODUCAO P
LEFT JOIN TEMPORADA T
    ON T.id_producao = P.id_producao
JOIN CONTEUDO C
    ON C.id_temporada = T.id_temporada
    OR C.id_producao = P.id_producao;

-- inicio teste
INSERT INTO Producao (id_producao,nome_producao,tipo_producao,data_lancamento) VALUES
    (1, 'Filme 1', 'Filme', '2020-01-01'),
    (2, 'Serie 2', 'Serie', '2020-01-01'),
    (3, 'Serie 3', 'Serie', '2020-01-01');
INSERT INTO Filme (id_producao,tipo_producao) VALUES (1, 'Filme');
INSERT INTO Serie (id_producao,tipo_producao) VALUES (2, 'Serie'), (3, 'Serie');
INSERT INTO Temporada (id_temporada,id_producao,num_eps_temporada,numero_temporada) VALUES
    (21, 2, 2, 1),
    (22, 2, 1, 2);
INSERT INTO Conteudo (id_conteudo,id_producao,id_temporada,numero_episodio,nome_conteudo,duracao_minutos,path_video) VALUES
    (10, 1, NULL, NULL, 'Filme 1', 90, '/testes/c10.mp4'),
    (20, NULL, 21, 1, 'T1E1', 40, '/testes/c20.mp4'),
    (21, NULL, 21, 2, 'T1E2', 40, '/testes/c21.mp4'),
    (22, NULL, 22, 1, 'T2E1', 40, '/testes/c22.mp4');

SELECT * FROM ViewConteudoPorProducao ORDER BY id_producao, id_conteudo;
-- fim teste


-- CONSULTA 1 - GetTop10FilmesMaisAssistidos 
-- 10 filmes/especiais mais assistidos.
-- Teste: 12 filmes/especiais, so os 10 mais vistos aparecem; a serie 105 e o filme 103 (sem visualizacoes) nao aparecem.

-- inicio teste
INSERT INTO Usuario (id_usuario,primeiro_nome_usuario,ultimo_nome_usuario,email,data_nascimento,hash_senha,pais) VALUES
    (1, 'Usuario', 'Teste1', 'usuario1@teste.local', '1998-01-01', 'hash1', 'Brasil'),
    (2, 'Usuario', 'Teste2', 'usuario2@teste.local', '1998-01-01', 'hash2', 'Brasil');

INSERT INTO Perfil (id_perfil,id_usuario,nome_perfil) VALUES
    (1, 1, 'Perfil1'),
    (2, 2, 'Perfil2');

INSERT INTO Producao (id_producao,nome_producao,tipo_producao,data_lancamento,curtidas) VALUES
    (101, 'Filme 101', 'Filme', '2020-01-01', 0),
    (102, 'Filme 102', 'Filme', '2020-01-01', 0),
    (103, 'Filme 103', 'Filme', '2020-01-01', 0),
    (104, 'Especial 104', 'Especial', '2020-01-01', 0),
    (105, 'Serie 105', 'Serie', '2020-01-01', 0),
    (106, 'Filme 106', 'Filme', '2020-01-01', 0),
    (107, 'Filme 107', 'Filme', '2020-01-01', 0),
    (108, 'Filme 108', 'Filme', '2020-01-01', 0),
    (109, 'Filme 109', 'Filme', '2020-01-01', 0),
    (110, 'Filme 110', 'Filme', '2020-01-01', 0),
    (111, 'Filme 111', 'Filme', '2020-01-01', 0),
    (112, 'Filme 112', 'Filme', '2020-01-01', 0),
    (113, 'Filme 113', 'Filme', '2020-01-01', 0);

INSERT INTO Filme (id_producao,tipo_producao) VALUES
    (101, 'Filme'),
    (102, 'Filme'),
    (103, 'Filme'),
    (104, 'Especial'),
    (106, 'Filme'),
    (107, 'Filme'),
    (108, 'Filme'),
    (109, 'Filme'),
    (110, 'Filme'),
    (111, 'Filme'),
    (112, 'Filme'),
    (113, 'Filme');

INSERT INTO Serie (id_producao,tipo_producao) VALUES
    (105, 'Serie');

INSERT INTO Temporada (id_temporada,id_producao,num_eps_temporada,numero_temporada) VALUES
    (301, 105, 1, 1);

INSERT INTO Conteudo (id_conteudo,id_producao,id_temporada,numero_episodio,nome_conteudo,duracao_minutos,path_video) VALUES
    (201, 101, NULL, NULL, 'Conteudo 201', 90, '/testes/c201.mp4'),
    (202, 102, NULL, NULL, 'Conteudo 202', 90, '/testes/c202.mp4'),
    (203, 103, NULL, NULL, 'Conteudo 203', 90, '/testes/c203.mp4'),
    (204, 104, NULL, NULL, 'Conteudo 204', 90, '/testes/c204.mp4'),
    (205, NULL, 301, 1, 'Conteudo 205', 45, '/testes/c205.mp4'),
    (206, 106, NULL, NULL, 'Conteudo 206', 90, '/testes/c206.mp4'),
    (207, 107, NULL, NULL, 'Conteudo 207', 90, '/testes/c207.mp4'),
    (208, 108, NULL, NULL, 'Conteudo 208', 90, '/testes/c208.mp4'),
    (209, 109, NULL, NULL, 'Conteudo 209', 90, '/testes/c209.mp4'),
    (210, 110, NULL, NULL, 'Conteudo 210', 90, '/testes/c210.mp4'),
    (211, 111, NULL, NULL, 'Conteudo 211', 90, '/testes/c211.mp4'),
    (212, 112, NULL, NULL, 'Conteudo 212', 90, '/testes/c212.mp4'),
    (213, 113, NULL, NULL, 'Conteudo 213', 90, '/testes/c213.mp4');

INSERT INTO PerfilConteudo (id_perfil,id_conteudo,data_visualizacao,tempo_assistido) VALUES
    (1, 201, '2026-01-01 10:00:01', 45),
    (1, 201, '2026-01-01 10:00:02', 45),
    (2, 201, '2026-01-01 10:00:03', 45),
    (1, 202, '2026-01-01 10:00:04', 45),
    (1, 204, '2026-01-01 10:00:05', 45),
    (2, 204, '2026-01-01 10:00:06', 45),
    (1, 205, '2026-01-01 10:00:07', 45),
    (2, 205, '2026-01-01 10:00:08', 45),
    (1, 206, '2026-01-01 10:00:09', 45),
    (1, 207, '2026-01-01 10:00:10', 45),
    (1, 208, '2026-01-01 10:00:11', 45),
    (1, 209, '2026-01-01 10:00:12', 45),
    (1, 210, '2026-01-01 10:00:13', 45),
    (1, 211, '2026-01-01 10:00:14', 45),
    (1, 212, '2026-01-01 10:00:15', 45),
    (1, 213, '2026-01-01 10:00:16', 45);
-- fim teste

SELECT
    P.*, COUNT(V.id_conteudo) AS num_visualizacoes
FROM PRODUCAO P
JOIN FILME F
    ON F.id_producao = P.id_producao
JOIN ViewConteudoPorProducao V
    ON V.id_producao = F.id_producao
JOIN PERFILCONTEUDO PC
    ON PC.id_conteudo = V.id_conteudo
GROUP BY
    P.id_producao
ORDER BY num_visualizacoes DESC, P.id_producao ASC
LIMIT 10;


-- CONSULTA 2 - GetProducoesComGeneroFavoritoPerfil
-- Producoes do(s) genero(s) mais assistido(s) pelo perfil 1.
-- Teste: perfil 1 ve mais Terror que Comedia -> aparecem os Terror (1 e 3, mesmo o nao visto); o perfil 2 nao interfere.

-- inicio teste

INSERT INTO Usuario (id_usuario,primeiro_nome_usuario,ultimo_nome_usuario,email,data_nascimento,hash_senha,pais) VALUES
    (1, 'Usuario', 'Teste1', 'usuario1@teste.local', '1998-01-01', 'hash1', 'Brasil');
INSERT INTO Perfil (id_perfil,id_usuario,nome_perfil) VALUES
    (1, 1, 'Perfil1'),
    (2, 1, 'Perfil2');
INSERT INTO Producao (id_producao,nome_producao,tipo_producao,data_lancamento) VALUES
    (1, 'Terror 1', 'Filme', '2020-01-01'),
    (2, 'Comedia 2', 'Filme', '2020-01-01'),
    (3, 'Terror 3', 'Filme', '2020-01-01'),
    (4, 'Comedia 4', 'Filme', '2020-01-01');
INSERT INTO Filme (id_producao,tipo_producao) VALUES
    (1, 'Filme'), (2, 'Filme'), (3, 'Filme'), (4, 'Filme');
INSERT INTO ProducaoGenero (id_producao,nome_genero) VALUES
    (1, 'Terror'), (2, 'Comedia'), (3, 'Terror'), (4, 'Comedia');
INSERT INTO Conteudo (id_conteudo,id_producao,id_temporada,numero_episodio,nome_conteudo,duracao_minutos,path_video) VALUES
    (11, 1, NULL, NULL, 'Terror 1', 90, '/testes/c11.mp4'),
    (12, 2, NULL, NULL, 'Comedia 2', 90, '/testes/c12.mp4'),
    (13, 3, NULL, NULL, 'Terror 3', 90, '/testes/c13.mp4'),
    (14, 4, NULL, NULL, 'Comedia 4', 90, '/testes/c14.mp4');
INSERT INTO PerfilConteudo (id_perfil,id_conteudo,data_visualizacao,tempo_assistido) VALUES
    (1, 11, '2026-01-01 10:00', 90),
    (1, 11, '2026-01-02 10:00', 90),
    (1, 12, '2026-01-03 10:00', 90),
    (2, 12, '2026-01-01 10:00', 90),
    (2, 12, '2026-01-02 10:00', 90),
    (2, 14, '2026-01-03 10:00', 90);
-- fim teste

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
    WHERE PC.id_perfil = 1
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
        WHERE PC.id_perfil = 1
        GROUP BY PG.nome_genero
    )
);


-- CONSULTA 3 - Get10SeriesParaMaratonar
-- Ate 10 series (sem minisseries) com pelo menos 2 temporadas e 10 episodios.
-- Teste: so a Serie A aparece; B tem 1 temporada, C e minisserie e D tem poucos episodios.

-- inicio teste

INSERT INTO Producao (id_producao,nome_producao,tipo_producao,data_lancamento) VALUES
    (1, 'Serie A', 'Serie', '2020-01-01'),
    (2, 'Serie B', 'Serie', '2020-01-01'),
    (3, 'Mini C', 'MiniSerie', '2020-01-01'),
    (4, 'Serie D', 'Serie', '2020-01-01');
INSERT INTO Serie (id_producao,tipo_producao) VALUES
    (1, 'Serie'), (2, 'Serie'), (3, 'MiniSerie'), (4, 'Serie');
INSERT INTO Temporada (id_temporada,id_producao,num_eps_temporada,numero_temporada) VALUES
    (11, 1, 5, 1), (12, 1, 5, 2),
    (21, 2, 10, 1),
    (31, 3, 5, 1), (32, 3, 5, 2),
    (41, 4, 2, 1), (42, 4, 2, 2);
-- gera num_eps_temporada episodios por temporada
INSERT INTO Conteudo (id_conteudo,id_producao,id_temporada,numero_episodio,nome_conteudo,duracao_minutos,path_video)
SELECT T.id_temporada * 100 + n, NULL, T.id_temporada, n, 'Episodio ' || n, 40,
       '/testes/c' || (T.id_temporada * 100 + n) || '.mp4'
FROM Temporada T, generate_series(1, T.num_eps_temporada) AS n;
-- fim teste

SELECT
    P.*,
    COUNT(DISTINCT T.id_temporada) AS num_temporadas,
    COUNT(C.id_conteudo) AS num_episodios
FROM PRODUCAO P
JOIN SERIE S
    ON S.id_producao = P.id_producao
JOIN TEMPORADA T
    ON T.id_producao = S.id_producao
JOIN CONTEUDO C
    ON C.id_temporada = T.id_temporada
WHERE P.tipo_producao = 'Serie'
GROUP BY
    P.id_producao
HAVING COUNT(DISTINCT T.id_temporada) >= 2
    AND COUNT(C.id_conteudo) >= 10
ORDER BY num_episodios DESC
LIMIT 10;


-- CONSULTA 4 - Get10ProducoesMaisVistasQueUsuarioNaoViu
-- 10 producoes mais vistas que o usuario 1 nunca viu (em nenhum perfil).
-- Teste: producao 1 foi vista pelo 2o perfil do usuario 1 (nao aparece); 2 e 3 aparecem com 2 e 1 visualizacoes; 4 nunca foi vista.

-- inicio teste

INSERT INTO Usuario (id_usuario,primeiro_nome_usuario,ultimo_nome_usuario,email,data_nascimento,hash_senha,pais) VALUES
    (1, 'Usuario', 'Teste1', 'usuario1@teste.local', '1998-01-01', 'hash1', 'Brasil'),
    (2, 'Usuario', 'Teste2', 'usuario2@teste.local', '1998-01-01', 'hash2', 'Brasil');
INSERT INTO Perfil (id_perfil,id_usuario,nome_perfil) VALUES
    (1, 1, 'Perfil1'),
    (2, 1, 'Perfil2'),
    (3, 2, 'Perfil3');
INSERT INTO Producao (id_producao,nome_producao,tipo_producao,data_lancamento) VALUES
    (1, 'Filme 1', 'Filme', '2020-01-01'),
    (2, 'Filme 2', 'Filme', '2020-01-01'),
    (3, 'Filme 3', 'Filme', '2020-01-01'),
    (4, 'Filme 4', 'Filme', '2020-01-01');
INSERT INTO Filme (id_producao,tipo_producao) VALUES
    (1, 'Filme'), (2, 'Filme'), (3, 'Filme'), (4, 'Filme');
INSERT INTO Conteudo (id_conteudo,id_producao,id_temporada,numero_episodio,nome_conteudo,duracao_minutos,path_video) VALUES
    (11, 1, NULL, NULL, 'Filme 1', 90, '/testes/c11.mp4'),
    (12, 2, NULL, NULL, 'Filme 2', 90, '/testes/c12.mp4'),
    (13, 3, NULL, NULL, 'Filme 3', 90, '/testes/c13.mp4'),
    (14, 4, NULL, NULL, 'Filme 4', 90, '/testes/c14.mp4');
INSERT INTO PerfilConteudo (id_perfil,id_conteudo,data_visualizacao,tempo_assistido) VALUES
    (2, 11, '2026-01-01 10:00', 90),
    (3, 11, '2026-01-01 10:00', 90),
    (3, 12, '2026-01-01 10:00', 90),
    (3, 12, '2026-01-02 10:00', 90),
    (3, 13, '2026-01-01 10:00', 90);
-- fim teste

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
    WHERE PF.id_usuario = 1
)
GROUP BY
    P.id_producao
ORDER BY num_visualizacoes DESC
LIMIT 10;


-- CONSULTA 5 - GetProducoesDeAtoresComProducoesAcimaDaMediaDeCurtidas
-- Producoes dos atores cuja media de curtidas e maior que a media geral.
-- Teste: media geral 300; ator 1 (600) e ator 3 (350) aparecem com suas producoes, ator 2 (150) nao.

-- inicio teste

INSERT INTO Producao (id_producao,nome_producao,tipo_producao,data_lancamento,curtidas) VALUES
    (1, 'Filme 1', 'Filme', '2020-01-01', 100),
    (2, 'Filme 2', 'Filme', '2020-01-01', 200),
    (3, 'Filme 3', 'Filme', '2020-01-01', 600);
INSERT INTO Ator (id_ator,nome,data_nascimento) VALUES
    (1, 'Ator 1', '1980-01-01'),
    (2, 'Ator 2', '1980-01-01'),
    (3, 'Ator 3', '1980-01-01');
INSERT INTO ProducaoAtor (id_producao,id_ator) VALUES
    (3, 1),
    (1, 2), (2, 2),
    (1, 3), (3, 3);
-- fim teste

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


-- CONSULTA 6 - GetProdutorasComNenhumaProducaoAbaixoDaMediaDeCurtidas
-- Produtoras sem nenhuma producao abaixo da media de curtidas.
-- Teste: media 300; produtora 1 so tem producao acima (aparece), a 2 tem uma abaixo e a 3 nao tem producoes.

-- inicio teste
INSERT INTO Producao (id_producao,nome_producao,tipo_producao,data_lancamento,curtidas) VALUES
    (1, 'Filme 1', 'Filme', '2020-01-01', 100),
    (2, 'Filme 2', 'Filme', '2020-01-01', 200),
    (3, 'Filme 3', 'Filme', '2020-01-01', 600);
INSERT INTO Produtora (id_produtora,nome,ano_criacao) VALUES
    (1, 'Produtora 1', 2000),
    (2, 'Produtora 2', 2000),
    (3, 'Produtora 3', 2000);
INSERT INTO ProducaoProdutora (id_producao,id_produtora) VALUES
    (3, 1),
    (1, 2), (3, 2);
-- fim teste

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


-- CONSULTA 7 - GetEstatisticasDeVisualizacaoPorPerfil
-- Visualizacoes, conteudos distintos e tempo total assistido de cada perfil do usuario 1.
-- Teste: perfil 1 (3, 2, 120), perfil 2 (1, 1, 10), perfil 3 sem visualizacoes (0, 0, 0); perfil 4 e de outro usuario.

-- inicio teste

INSERT INTO Usuario (id_usuario,primeiro_nome_usuario,ultimo_nome_usuario,email,data_nascimento,hash_senha,pais) VALUES
    (1, 'Usuario', 'Teste1', 'usuario1@teste.local', '1998-01-01', 'hash1', 'Brasil'),
    (2, 'Usuario', 'Teste2', 'usuario2@teste.local', '1998-01-01', 'hash2', 'Brasil');
INSERT INTO Perfil (id_perfil,id_usuario,nome_perfil) VALUES
    (1, 1, 'Perfil1'),
    (2, 1, 'Perfil2'),
    (3, 1, 'Perfil3'),
    (4, 2, 'Perfil4');
INSERT INTO Producao (id_producao,nome_producao,tipo_producao,data_lancamento) VALUES
    (1, 'Filme 1', 'Filme', '2020-01-01'),
    (2, 'Filme 2', 'Filme', '2020-01-01');
INSERT INTO Filme (id_producao,tipo_producao) VALUES (1, 'Filme'), (2, 'Filme');
INSERT INTO Conteudo (id_conteudo,id_producao,id_temporada,numero_episodio,nome_conteudo,duracao_minutos,path_video) VALUES
    (10, 1, NULL, NULL, 'Filme 1', 90, '/testes/c10.mp4'),
    (11, 2, NULL, NULL, 'Filme 2', 90, '/testes/c11.mp4');
INSERT INTO PerfilConteudo (id_perfil,id_conteudo,data_visualizacao,tempo_assistido) VALUES
    (1, 10, '2026-01-01 10:00', 30),
    (1, 10, '2026-01-02 10:00', 40),
    (1, 11, '2026-01-03 10:00', 50),
    (2, 10, '2026-01-01 10:00', 10),
    (4, 10, '2026-01-01 10:00', 90);
-- fim teste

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
WHERE U.id_usuario = 1
GROUP BY
    PF.id_perfil,
    PF.nome_perfil
ORDER BY tempo_total_assistido DESC;


-- CONSULTA 8 - GetProducoesDeDiretoresVistosPorPerfil
-- Producoes dos diretores de algo que o perfil 1 assistiu.
-- Teste: diretor 1 tem a producao 1 (vista) e a 2 (nao vista), as duas aparecem; diretor 2 so foi visto pelo perfil 2.

-- inicio teste

INSERT INTO Usuario (id_usuario,primeiro_nome_usuario,ultimo_nome_usuario,email,data_nascimento,hash_senha,pais) VALUES
    (1, 'Usuario', 'Teste1', 'usuario1@teste.local', '1998-01-01', 'hash1', 'Brasil');
INSERT INTO Perfil (id_perfil,id_usuario,nome_perfil) VALUES
    (1, 1, 'Perfil1'),
    (2, 1, 'Perfil2');
INSERT INTO Producao (id_producao,nome_producao,tipo_producao,data_lancamento) VALUES
    (1, 'Filme 1', 'Filme', '2020-01-01'),
    (2, 'Filme 2', 'Filme', '2020-01-01'),
    (3, 'Filme 3', 'Filme', '2020-01-01');
INSERT INTO Filme (id_producao,tipo_producao) VALUES (1, 'Filme'), (2, 'Filme'), (3, 'Filme');
INSERT INTO Diretor (id_diretor,nome,data_nascimento) VALUES
    (1, 'Diretor 1', '1970-01-01'),
    (2, 'Diretor 2', '1970-01-01');
INSERT INTO ProducaoDiretor (id_producao,id_diretor) VALUES
    (1, 1), (2, 1), (3, 2);
INSERT INTO Conteudo (id_conteudo,id_producao,id_temporada,numero_episodio,nome_conteudo,duracao_minutos,path_video) VALUES
    (11, 1, NULL, NULL, 'Filme 1', 90, '/testes/c11.mp4'),
    (12, 2, NULL, NULL, 'Filme 2', 90, '/testes/c12.mp4'),
    (13, 3, NULL, NULL, 'Filme 3', 90, '/testes/c13.mp4');
INSERT INTO PerfilConteudo (id_perfil,id_conteudo,data_visualizacao,tempo_assistido) VALUES
    (1, 11, '2026-01-01 10:00', 90),
    (2, 13, '2026-01-01 10:00', 90);
-- fim teste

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
    WHERE PC.id_perfil = 1
);


-- CONSULTA 9 - GetSeriesComTodosEpisodiosMenoresQue30Minutos
-- Series em que todos os episodios tem menos de 30 minutos.
-- Teste: serie 1 (20 e 25 min) aparece; serie 2 tem um de 45 min; filme 3 nao e serie.

-- inicio teste

INSERT INTO Producao (id_producao,nome_producao,tipo_producao,data_lancamento) VALUES
    (1, 'Serie 1', 'Serie', '2020-01-01'),
    (2, 'Serie 2', 'Serie', '2020-01-01'),
    (3, 'Filme 3', 'Filme', '2020-01-01');
INSERT INTO Serie (id_producao,tipo_producao) VALUES (1, 'Serie'), (2, 'Serie');
INSERT INTO Filme (id_producao,tipo_producao) VALUES (3, 'Filme');
INSERT INTO Temporada (id_temporada,id_producao,num_eps_temporada,numero_temporada) VALUES
    (11, 1, 2, 1),
    (21, 2, 2, 1);
INSERT INTO Conteudo (id_conteudo,id_producao,id_temporada,numero_episodio,nome_conteudo,duracao_minutos,path_video) VALUES
    (101, NULL, 11, 1, 'S1E1', 20, '/testes/c101.mp4'),
    (102, NULL, 11, 2, 'S1E2', 25, '/testes/c102.mp4'),
    (201, NULL, 21, 1, 'S2E1', 20, '/testes/c201.mp4'),
    (202, NULL, 21, 2, 'S2E2', 45, '/testes/c202.mp4'),
    (301, 3, NULL, NULL, 'Filme 3', 10, '/testes/c301.mp4');
-- fim teste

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


-- CONSULTA 10 - GetEpisodiosDeProducaoSerie
-- Episodios da serie 1 por temporada e episodio.
-- Teste: episodios inseridos fora de ordem saem ordenados; a serie 2 nao aparece.

-- inicio teste

INSERT INTO Producao (id_producao,nome_producao,tipo_producao,data_lancamento) VALUES
    (1, 'Serie 1', 'Serie', '2020-01-01'),
    (2, 'Serie 2', 'Serie', '2020-01-01');
INSERT INTO Serie (id_producao,tipo_producao) VALUES (1, 'Serie'), (2, 'Serie');
INSERT INTO Temporada (id_temporada,id_producao,num_eps_temporada,numero_temporada) VALUES
    (12, 1, 1, 2),
    (11, 1, 2, 1),
    (21, 2, 1, 1);
INSERT INTO Conteudo (id_conteudo,id_producao,id_temporada,numero_episodio,nome_conteudo,duracao_minutos,path_video) VALUES
    (121, NULL, 12, 1, 'T2E1', 40, '/testes/c121.mp4'),
    (112, NULL, 11, 2, 'T1E2', 40, '/testes/c112.mp4'),
    (111, NULL, 11, 1, 'T1E1', 40, '/testes/c111.mp4'),
    (211, NULL, 21, 1, 'Outra serie', 40, '/testes/c211.mp4');
-- fim teste

SELECT T.numero_temporada, C.*
FROM SERIE S
JOIN TEMPORADA T
    ON T.id_producao = S.id_producao
JOIN CONTEUDO C
    ON C.id_temporada = T.id_temporada
WHERE S.id_producao = 1
ORDER BY T.numero_temporada, C.numero_episodio;
