-- 1. ESTRUTURA DAS TABELAS

DROP TABLE IF EXISTS
    PerfilConteudo,
    ProducaoProdutora,
    ProducaoDiretor,
    ProducaoAtor,
    ProducaoGenero,
    Conteudo,
    Temporada,
    Serie,
    Filme,
    Perfil,
    Produtora,
    Diretor,
    Ator,
    Producao,
    Usuario
CASCADE;


CREATE TABLE Usuario (
    id_usuario            INT          NOT NULL,
    primeiro_nome_usuario VARCHAR(50)  NOT NULL,
    ultimo_nome_usuario   VARCHAR(50)  NOT NULL,
    email                 VARCHAR(120) NOT NULL,
    data_nascimento       DATE         NOT NULL,
    hash_senha            VARCHAR(255) NOT NULL,
    pais                  VARCHAR(60)  NOT NULL,
    PRIMARY KEY (id_usuario),
    UNIQUE (email)
);

CREATE TABLE Perfil (
    id_perfil   INT         NOT NULL,
    id_usuario  INT         NOT NULL,
    nome_perfil VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_perfil),
    UNIQUE (id_usuario, nome_perfil),
    FOREIGN KEY (id_usuario) REFERENCES Usuario (id_usuario)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE Producao (
    id_producao     INT          NOT NULL,
    nome_producao   VARCHAR(150) NOT NULL,
    tipo_producao   VARCHAR(20)  NOT NULL,
    data_lancamento DATE         NOT NULL,
    curtidas        INT          NOT NULL DEFAULT 0,

    PRIMARY KEY (id_producao),

    UNIQUE (id_producao, tipo_producao),

    CHECK (tipo_producao IN (
        'Serie', 'Filme', 'Especial', 'MiniSerie'
    )),
    CHECK (curtidas >= 0)
);

CREATE TABLE Filme (
    id_producao   INT         NOT NULL,
    tipo_producao VARCHAR(20) NOT NULL,

    PRIMARY KEY (id_producao),

    FOREIGN KEY (id_producao, tipo_producao)
        REFERENCES Producao(id_producao, tipo_producao)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CHECK (tipo_producao IN ('Filme', 'Especial'))
);

CREATE TABLE Serie (
    id_producao   INT         NOT NULL,
    tipo_producao VARCHAR(20) NOT NULL,

    PRIMARY KEY (id_producao),

    FOREIGN KEY (id_producao, tipo_producao)
        REFERENCES Producao(id_producao, tipo_producao)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CHECK (tipo_producao IN ('Serie', 'MiniSerie'))
);

CREATE TABLE Temporada (
    id_temporada      INT NOT NULL,
    id_producao       INT NOT NULL,
    num_eps_temporada INT NOT NULL,
    numero_temporada  INT NOT NULL,

    PRIMARY KEY (id_temporada),

    UNIQUE (id_producao, numero_temporada),

    FOREIGN KEY (id_producao) REFERENCES Serie(id_producao)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CHECK (numero_temporada > 0),
    CHECK (num_eps_temporada > 0)
);

CREATE TABLE Conteudo (
    id_conteudo     INT          NOT NULL,
    id_producao     INT,
    id_temporada    INT,
    numero_episodio INT,
    nome_conteudo   VARCHAR(150) NOT NULL,
    duracao_minutos INT          NOT NULL,
    path_video      VARCHAR(255) NOT NULL,

    PRIMARY KEY (id_conteudo),

    UNIQUE (id_producao),
    UNIQUE (id_temporada, numero_episodio),
    UNIQUE (path_video),

    FOREIGN KEY (id_producao)
        REFERENCES Filme(id_producao)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    FOREIGN KEY (id_temporada)
        REFERENCES Temporada(id_temporada)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CHECK (duracao_minutos > 0),
    CHECK (numero_episodio > 0),

    CHECK (
        (id_producao IS NOT NULL
         AND id_temporada IS NULL
         AND numero_episodio IS NULL)
        OR
        (id_producao IS NULL
         AND id_temporada IS NOT NULL
         AND numero_episodio IS NOT NULL)
    )
);

CREATE TABLE Ator (
    id_ator         INT          NOT NULL,
    nome            VARCHAR(120) NOT NULL,
    data_nascimento DATE         NOT NULL,
    PRIMARY KEY (id_ator)
);

CREATE TABLE Diretor (
    id_diretor      INT          NOT NULL,
    nome            VARCHAR(120) NOT NULL,
    data_nascimento DATE         NOT NULL,
    PRIMARY KEY (id_diretor)
);

CREATE TABLE Produtora (
    id_produtora INT          NOT NULL,
    nome         VARCHAR(120) NOT NULL,
    ano_criacao  INT          NOT NULL,
    PRIMARY KEY (id_produtora),
    UNIQUE (nome),
    CHECK (ano_criacao > 1800)
);

-- Tabelas intermediarias
CREATE TABLE ProducaoGenero (
    id_producao INT         NOT NULL,
    nome_genero VARCHAR(30) NOT NULL,
    PRIMARY KEY (id_producao, nome_genero),
    FOREIGN KEY (id_producao) REFERENCES Producao (id_producao)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CHECK (nome_genero IN (
        'Acao', 'Animacao', 'Comedia', 'Documentario', 'Fantasia', 'Romance', 'Terror'
    ))
);

CREATE TABLE ProducaoAtor (
    id_producao INT NOT NULL,
    id_ator     INT NOT NULL,
    PRIMARY KEY (id_producao, id_ator),
    FOREIGN KEY (id_producao) REFERENCES Producao (id_producao)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_ator) REFERENCES Ator (id_ator)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE ProducaoDiretor (
    id_producao INT NOT NULL,
    id_diretor  INT NOT NULL,
    PRIMARY KEY (id_producao, id_diretor),
    FOREIGN KEY (id_producao) REFERENCES Producao (id_producao)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_diretor) REFERENCES Diretor (id_diretor)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE ProducaoProdutora (
    id_producao  INT NOT NULL,
    id_produtora INT NOT NULL,
    PRIMARY KEY (id_producao, id_produtora),
    FOREIGN KEY (id_producao) REFERENCES Producao (id_producao)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_produtora) REFERENCES Produtora (id_produtora)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE PerfilConteudo (
    id_perfil         INT       NOT NULL,
    id_conteudo       INT       NOT NULL,
    data_visualizacao TIMESTAMP NOT NULL,
    tempo_assistido   INT       NOT NULL,
    PRIMARY KEY (id_perfil, id_conteudo, data_visualizacao),
    FOREIGN KEY (id_perfil) REFERENCES Perfil (id_perfil)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (id_conteudo) REFERENCES Conteudo (id_conteudo)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CHECK (tempo_assistido >= 0)
);