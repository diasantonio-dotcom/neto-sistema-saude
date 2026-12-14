
# Sistema de Gestão de Saúde (SGS)

## 1. Sobre o projeto

O Sistema de Gestão de Saúde (SGS) é um projeto acadêmico desenvolvido utilizando o MySQL, com o objetivo de organizar informações relacionadas à administração de uma rede de saúde.

O projeto aplica conceitos de banco de dados relacionais, modelagem de dados, criação de tabelas, relacionamentos, integridade referencial e manipulação de informações por meio dos comandos SQL.

## 2. Objetivo do sistema

O sistema tem como objetivo organizar os dados de pacientes, médicos, especialidades, unidades de saúde, convênios, consultas e prontuários.

A proposta é facilitar o armazenamento e a consulta dessas informações, permitindo que os dados estejam relacionados de maneira organizada dentro de um banco de dados relacional.

## 3. Entidades implementadas

O banco de dados possui oito tabelas:

1. **Unidade de Saúde:** armazena informações dos estabelecimentos de atendimento.
2. **Especialidade:** registra as especialidades médicas.
3. **Convênio:** armazena informações dos convênios.
4. **Paciente:** registra os dados cadastrais dos pacientes.
5. **Médico:** armazena informações dos profissionais de saúde.
6. **Médico Especialidade:** estabelece a relação entre médicos e especialidades.
7. **Consulta:** registra os atendimentos entre pacientes e médicos.
8. **Prontuário:** armazena informações clínicas relacionadas às consultas.

## 4. Tecnologias e ferramentas

- **MySQL:** sistema de gerenciamento do banco de dados relacional.
- **MySQL Workbench:** ferramenta utilizada para executar e administrar os comandos SQL.
- **GitHub:** plataforma utilizada para armazenar e organizar os arquivos do projeto.

## 5. Estrutura do repositório

O projeto está organizado da seguinte maneira:

- `script-ddl.sql`: criação e evolução da estrutura do banco de dados, incluindo tabelas, atributos, chaves primárias e estrangeiras.
- `script-dml.sql`: inserção, atualização e exclusão de registros.
- `script-dql.sql`: consultas SQL, cruzamento de informações e elaboração de relatórios.
- `modelagem/`: documentação da modelagem, diagramas e atividades anteriores.
- `resultados/`: capturas de tela que demonstram a execução dos comandos no MySQL Workbench.

## 6. Linguagem SQL utilizada

O desenvolvimento utiliza três grupos principais de comandos SQL:

### DDL — Data Definition Language

Utilizado para criar e modificar a estrutura do banco de dados.

Exemplos:
- CREATE
- ALTER
- DROP

### DML — Data Manipulation Language

Utilizado para manipular os registros armazenados.

Exemplos:
- INSERT
- UPDATE
- DELETE

### DQL — Data Query Language

Utilizado para consultar e analisar os dados.

Exemplos:
- SELECT
- WHERE
- JOIN
- GROUP BY
- ORDER BY
- COUNT
- SUM
- AVG

## 7. Relatórios e consultas

O projeto possui consultas destinadas à análise das informações cadastradas, incluindo:

- Cruzamento de dados de pacientes, médicos, unidades e consultas.
- Identificação de pacientes sem consultas registradas.
- Indicadores de faturamento por convênio e unidade de saúde.

Essas consultas demonstram como o banco de dados pode ser utilizado para obter informações e auxiliar na análise dos atendimentos.

## 8. Ordem de execução

Para executar o projeto no MySQL Workbench, deve-se seguir a sequência:

1. `script-ddl.sql`
2. `script-dml.sql`
3. `script-dql.sql`

É importante observar que o DDL contém comandos de evolução da estrutura. Caso o banco já tenha sido criado, esses comandos de alteração não devem ser executados novamente sem preparação adequada.

## 9. Considerações finais

O Sistema de Gestão de Saúde permitiu aplicar conhecimentos de modelagem e banco de dados relacionais, trabalhando com criação de tabelas, relacionamentos, chaves primárias, chaves estrangeiras, manipulação de registros e consultas SQL.

O projeto demonstra a importância da organização dos dados para o gerenciamento de informações em uma instituição de saúde.

---

**Projeto acadêmico — Sistema de Gestão de Saúde (SGS).**

