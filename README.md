# Trabalho Netflix

Catálogo de filmes e séries desenvolvido como trabalho acadêmico, usando Angular, FastAPI e PostgreSQL.

## Estrutura de pastas

```text
trabalho-netflix/
├── backend/
│   ├── core/
│   │   └── database.py            # Conexão com o PostgreSQL e leitura do .env
│   ├── repositories/
│   │   ├── querys/               # Consultas SQL utilizadas pela API
│   │   ├── querys.sql            # Consultas e exemplos SQL do trabalho
│   │   ├── tables.sql            # Criação das tabelas
│   │   └── test_data.sql         # Dados de exemplo e view utilizada nas consultas
│   ├── routers/                  # Rotas de filmes, séries e produções
│   ├── schemas/                  # Modelos de resposta da API
│   ├── services/                 # Execução das consultas SQL
│   └── main.py                   # Entrada da aplicação FastAPI
├── frontend/
│   ├── src/
│   │   ├── app/
│   │   │   ├── components/       # Componentes da interface
│   │   │   ├── models/           # Tipos e modelos de dados
│   │   │   ├── pages/            # Páginas da aplicação
│   │   │   └── services/         # Comunicação com a API
│   │   ├── proxy.conf.json       # Encaminhamento de requisições para o backend
│   │   └── styles.scss           # Estilos globais
│   ├── angular.json             # Configuração do Angular
│   └── package.json             # Dependências e scripts do frontend
├── .env.example                 # Exemplo de configuração do banco
├── .gitignore
├── requirements.txt             # Dependências Python com versões fixadas
└── README.md
```

## Pré-requisitos

- Python com `venv` e `pip`.
- Node.js e npm. Versões aceitas pelo Angular CLI do projeto: `^22.22.3`, `^24.15.0` ou `>=26.0.0`.
- PostgreSQL e o cliente `psql`.

Execute os comandos na raiz do projeto, exceto quando houver um `cd` indicando outra pasta.

## 1. Criar e ativar o ambiente virtual

No Linux ou macOS:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

No Windows (PowerShell):

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
```

Ative o ambiente virtual sempre que abrir um novo terminal para rodar o backend.

## 2. Instalar os pacotes Python

Com o ambiente virtual ativo:

```bash
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

Para atualizar o `requirements.txt` depois de instalar novos pacotes no ambiente virtual:

```bash
python -m pip freeze > requirements.txt
```

## 3. Configurar o banco de dados

Copie o arquivo de exemplo para `.env` na raiz:

```bash
cp .env.example .env
```

No Windows (PowerShell), use:

```powershell
Copy-Item .env.example .env
```

Edite o `.env` com os dados do seu PostgreSQL:

```dotenv
DB_HOST=localhost
DB_PORT=5432
DB_NAME=trabalho_netflix
DB_USER=postgres
DB_PASSWORD=substitua_pela_sua_senha
```

O `.env` está no `.gitignore` e não deve ser enviado ao repositório.

Com o PostgreSQL rodando, crie o banco e carregue as tabelas e os dados de exemplo. Use os mesmos dados de conexão do `.env`:

```bash
psql -h localhost -p 5432 -U postgres -d postgres -c "CREATE DATABASE trabalho_netflix;"
psql -h localhost -p 5432 -U postgres -d trabalho_netflix -v ON_ERROR_STOP=1 -f backend/repositories/tables.sql
psql -h localhost -p 5432 -U postgres -d trabalho_netflix -v ON_ERROR_STOP=1 -f backend/repositories/test_data.sql
```

O `psql` poderá solicitar a senha. Caso o banco já exista, pule o comando de criação.

`tables.sql` apaga e recria as tabelas, então use um banco separado para o projeto. Execute `test_data.sql` uma vez, com as tabelas vazias. Esse script também cria a view usada nas consultas da API. O arquivo `querys.sql` não faz parte da inicialização.

## 4. Instalar as dependências do frontend

```bash
cd frontend
npm install
cd ..
```

Não precisa instalar o Angular CLI globalmente; ele já está nas dependências do frontend.

## 5. Iniciar os dois servidores

Abra dois terminais, um para o backend e outro para o frontend.

### Terminal 1: backend

Na raiz do projeto, com o ambiente virtual ativo:

```bash
python -m uvicorn backend.main:app --reload --host 127.0.0.1 --port 8000
```

Execute esse comando na raiz: os imports Python e os caminhos dos arquivos SQL dependem desse diretório.

### Terminal 2: frontend

Partindo da raiz do projeto:

```bash
cd frontend
npm start
```

O proxy do Angular encaminha as rotas `/movies`, `/series` e `/productions` para `http://localhost:8000`.

### Acessos locais

| Serviço | Endereço |
| --- | --- |
| Aplicação Angular | [localhost:4200](http://localhost:4200) |
| API — filmes mais assistidos | [localhost:8000/movies/top-10](http://localhost:8000/movies/top-10) |
| Documentação interativa da API (Swagger) | [localhost:8000/docs](http://localhost:8000/docs) |
| Documentação da API (ReDoc) | [localhost:8000/redoc](http://localhost:8000/redoc) |

Para encerrar os servidores, pressione `Ctrl+C` em cada terminal. Para sair do ambiente virtual, execute:

```bash
deactivate
```
