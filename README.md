
# Sistema de Gestão de Saúde (SGS)

## Sobre o projeto

O Sistema de Gestão de Saúde (SGS) é um projeto que desenvolvi para a atividade de Banco de Dados.

A ideia foi criar um banco de dados para organizar informações de uma rede de saúde, como pacientes, médicos, unidades de saúde, convênios, consultas e prontuários.

Durante o desenvolvimento, trabalhei com a criação das tabelas, os relacionamentos entre elas e os comandos SQL para inserir, atualizar, excluir e consultar informações.

## Objetivo do projeto

O objetivo é facilitar a organização dos dados de uma instituição de saúde, deixando as informações separadas em tabelas e relacionadas entre si.

Com isso, é possível consultar informações sobre os pacientes, médicos e atendimentos de maneira mais organizada.

## Tabelas do banco de dados

O banco de dados possui oito tabelas:

- **unidade_saude:** guarda as informações das unidades de saúde.
- **especialidade:** registra as especialidades médicas.
- **convenio:** armazena os dados dos convênios.
- **paciente:** guarda os dados dos pacientes.
- **medico:** registra as informações dos médicos.
- **medico_especialidade:** relaciona os médicos com suas especialidades.
- **consulta:** registra as consultas dos pacientes.
- **prontuario:** armazena as informações clínicas relacionadas às consultas.

## Ferramentas utilizadas

Durante o desenvolvimento, utilizei:

- **MySQL:** para criar e trabalhar com o banco de dados.
- **MySQL Workbench:** para executar os comandos SQL e visualizar as tabelas.
- **GitHub:** para guardar os arquivos e organizar o projeto.

## Organização dos arquivos

O repositório está organizado da seguinte forma:

- `script-ddl.sql`: contém os comandos utilizados para criar as tabelas e fazer alterações na estrutura do banco.
- `script-dml.sql`: contém os comandos para inserir, atualizar e excluir informações.
- `script-dql.sql`: contém as consultas utilizadas para buscar informações e gerar relatórios.
- `modelagem/`: possui os arquivos da modelagem do banco de dados e outras atividades.
- `resultados/`: contém prints das execuções realizadas no MySQL Workbench.

## Comandos SQL utilizados

Durante o projeto, trabalhei com três partes principais do SQL:

### DDL

Utilizei para criar o banco, as tabelas e fazer alterações na estrutura.

Alguns comandos:
- CREATE
- ALTER
- DROP

### DML

Utilizei para trabalhar com os registros cadastrados no banco.

Alguns comandos:
- INSERT
- UPDATE
- DELETE

### DQL

Utilizei para fazer consultas e buscar informações nas tabelas.

Alguns comandos:
- SELECT
- WHERE
- JOIN
- GROUP BY
- ORDER BY
- COUNT
- SUM
- AVG

## Consultas realizadas

Também desenvolvi algumas consultas para testar o funcionamento do banco de dados e obter informações.

Entre elas estão:

- Consulta que reúne informações de pacientes, médicos, unidades e convênios.
- Consulta para identificar pacientes que ainda não possuem consultas registradas.
- Relatório com informações de faturamento por convênio e unidade de saúde.

## Ordem de execução

Para executar os arquivos no MySQL Workbench, a sequência utilizada é:

1. `script-ddl.sql`
2. `script-dml.sql`
3. `script-dql.sql`

Observação: caso o banco já esteja criado, é necessário verificar quais comandos do DDL já foram executados antes de executar novamente as alterações.

## Considerações finais

Com esse projeto, consegui praticar os conteúdos estudados na disciplina de Banco de Dados, principalmente a criação de tabelas, os relacionamentos, as chaves primárias e estrangeiras e os comandos SQL.

Também pude entender melhor como organizar informações em um banco de dados e como realizar consultas para encontrar os dados cadastrados.
