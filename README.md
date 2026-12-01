# Monitoramento Ambiental Colaborativo

Trabalho da disciplina Fundamentos de Bancos de Dados (T02), UFC Quixadá, 2026.

Integrantes:
- Francisco Tiago de Souza Liberato
- Matheus Castelo Branco de Oliveira
- Marcos Vinícius de Morais Maniçoba

## Sobre o projeto

É um sistema em que moradores registram problemas ambientais da sua região (lixo descartado de forma irregular, queimadas, poluição de rios, etc.), confirmam e comentam registros de outras pessoas e acompanham cada ocorrência até ela ser resolvida. Moderadores encaminham os casos para órgãos responsáveis, e a comunidade também pode organizar ações de preservação, como mutirões de limpeza e plantio de árvores.

O banco de dados é PostgreSQL. Cada integrante fez uma tela em Python para operar uma tabela do banco (listar, inserir, editar e excluir).

## O que tem no repositório

- `sql/01_create.sql`: cria as tabelas e as restrições
- `sql/02_insert.sql`: insere os dados de exemplo
- `docs/`: relatório em PDF e diagramas (ER e esquema relacional)
- `app_<nome>/`: notebook com a tela de cada integrante

## Como rodar

Precisa de PostgreSQL, Python 3.10+ e Git.

Clone o repositório:

```bash
git clone <URL_DO_REPOSITORIO>
cd <NOME_DA_PASTA>
```

Crie o banco e rode os dois scripts, nessa ordem:

```bash
psql -U postgres -c "CREATE DATABASE monitoramento_ambiental;"
psql -U postgres -d monitoramento_ambiental -f sql/01_create.sql
psql -U postgres -d monitoramento_ambiental -f sql/02_insert.sql
```

O `01_create.sql` apaga e recria as tabelas, então pode ser executado de novo sem problema. Se preferir, dá para rodar os scripts pelo pgAdmin.

Instale as dependências (de preferência em um ambiente virtual):

```bash
python -m venv venv
source venv/bin/activate        # no Windows: venv\Scripts\activate
pip install -r requirements.txt
```

Os notebooks pegam a conexão da variável `DATABASE_URL`. Defina com o seu usuário e senha:

```bash
export DATABASE_URL="postgresql+psycopg2://postgres:SUA_SENHA@localhost:5432/monitoramento_ambiental"
```

No Windows (PowerShell):

```powershell
$env:DATABASE_URL="postgresql+psycopg2://postgres:SUA_SENHA@localhost:5432/monitoramento_ambiental"
```

Depois abra o notebook que quiser testar:

```bash
jupyter notebook app_<nome>/crud_<tabela>.ipynb
```

Rode todas as células e a tela aparece no final. Também dá para abrir só a interface:

```bash
panel serve app_<nome>/crud_<tabela>.ipynb --show
```

## Telas de cada integrante

- Francisco Tiago: tabela `<tabela>` (`app_<nome>/`)
- Matheus: tabela `<tabela>` (`app_<nome>/`)
- Marcos Vinícius: tabela `<tabela>` (`app_<nome>/`)

Todas fazem as quatro operações direto no banco e avisam o usuário quando um campo obrigatório fica vazio, quando um valor está repetido ou quando o registro não pode ser removido por estar ligado a outro.

## Se der erro

- `password authentication failed`: confira o usuário e a senha na `DATABASE_URL`.
- `database does not exist`: crie o banco antes (segundo passo de "Como rodar").
- `relation does not exist`: os scripts não foram executados, rode o `01_create.sql` primeiro.
- `ModuleNotFoundError`: ative o ambiente virtual e rode o `pip install` de novo.

## Tecnologias

Python, PostgreSQL, psycopg2, SQLAlchemy, Jupyter e Panel.
