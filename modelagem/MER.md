
# Modelagem do Banco de Dados — Sistema de Gestão de Saúde (SGS)

## 1. Apresentação

O Sistema de Gestão de Saúde (SGS) possui um banco de dados relacional desenvolvido em MySQL, com o objetivo de organizar informações de pacientes, médicos, unidades de saúde, especialidades, convênios, consultas e prontuários.

A implementação atual é composta por oito tabelas relacionadas entre si por meio de chaves primárias e estrangeiras.

## 2. Entidades implementadas

| Entidade | Descrição |
|---|---|
| UnidadeSaude | Armazena informações das unidades de saúde, como nome, tipo, endereço e telefone. |
| Especialidade | Armazena as especialidades médicas disponíveis no sistema. |
| Convenio | Registra os convênios utilizados nos atendimentos. |
| Paciente | Armazena os dados cadastrais dos pacientes. |
| Medico | Registra os dados dos profissionais médicos e sua unidade de saúde. |
| MedicoEspecialidade | Relaciona médicos às suas respectivas especialidades. |
| Consulta | Registra os atendimentos realizados ou agendados entre pacientes e médicos. |
| Prontuario | Armazena informações clínicas relacionadas a uma consulta. |

## 3. Atributos das entidades

### 3.1 UnidadeSaude
- id_unidade (PK)
- nome
- tipo
- endereco
- telefone
- ativa

### 3.2 Especialidade
- id_especialidade (PK)
- nome
- descricao
- duracao_padrao_min
- ativa

### 3.3 Convenio
- id_convenio (PK)
- nome
- tipo
- telefone_contato
- ativo

### 3.4 Paciente
- id_paciente (PK)
- nome
- data_nascimento
- telefone
- email
- endereco
- data_cadastro
- ativo
- data_ultima_atualizacao

### 3.5 Medico
- id_medico (PK)
- nome
- crm
- telefone
- email
- id_unidade (FK)
- ativo

### 3.6 MedicoEspecialidade
- id_medico (PK, FK)
- id_especialidade (PK, FK)
- data_inicio
- principal
- observacao

A chave primária é composta por id_medico e id_especialidade.

### 3.7 Consulta
- id_consulta (PK)
- id_paciente (FK)
- id_medico (FK)
- id_unidade (FK)
- id_convenio (FK, permite NULL)
- data_hora
- status
- motivo
- valor_cobrado
- observacao_cancelamento

### 3.8 Prontuario
- id_prontuario (PK)
- id_consulta (FK)
- data_registro
- queixa_principal
- diagnostico
- conduta
- observacoes

A coluna id_consulta possui restrição UNIQUE, permitindo no máximo um prontuário por consulta.

## 4. Relacionamentos e cardinalidades

1. UnidadeSaude (1,N) Medico:
   Uma unidade de saúde pode possuir vários médicos, enquanto cada médico está vinculado a uma unidade.

2. Medico (N,N) Especialidade:
   Um médico pode possuir várias especialidades e uma especialidade pode estar associada a vários médicos. Esse relacionamento é implementado pela tabela MedicoEspecialidade.

3. Paciente (1,N) Consulta:
   Um paciente pode possuir várias consultas, enquanto cada consulta pertence a um único paciente.

4. Medico (1,N) Consulta:
   Um médico pode realizar várias consultas, enquanto cada consulta está vinculada a um único médico.

5. UnidadeSaude (1,N) Consulta:
   Uma unidade de saúde pode registrar várias consultas, enquanto cada consulta está vinculada a uma unidade.

6. Convenio (1,N) Consulta:
   Um convênio pode estar associado a várias consultas. Cada consulta pode possuir um convênio ou não, pois o campo id_convenio permite NULL.

7. Consulta (1,0..1) Prontuario:
   Uma consulta pode possuir nenhum ou um prontuário. Cada prontuário está obrigatoriamente vinculado a uma única consulta.

## 5. Chaves primárias e estrangeiras

As chaves primárias identificam exclusivamente os registros de cada tabela.

As chaves estrangeiras estabelecem os relacionamentos entre as tabelas e ajudam a garantir a integridade referencial.

Principais relacionamentos implementados:

- medico.id_unidade referencia unidade_saude.id_unidade.
- medico_especialidade.id_medico referencia medico.id_medico.
- medico_especialidade.id_especialidade referencia especialidade.id_especialidade.
- consulta.id_paciente referencia paciente.id_paciente.
- consulta.id_medico referencia medico.id_medico.
- consulta.id_unidade referencia unidade_saude.id_unidade.
- consulta.id_convenio referencia convenio.id_convenio.
- prontuario.id_consulta referencia consulta.id_consulta.

## 6. Observações sobre a implementação

A modelagem apresentada corresponde à estrutura efetivamente implementada no arquivo script-ddl.sql.

O banco de dados possui oito tabelas, contemplando os principais cadastros e registros de atendimentos do Sistema de Gestão de Saúde.

O relacionamento entre paciente e prontuário ocorre indiretamente por meio da consulta. Dessa forma, cada prontuário registra informações clínicas de uma consulta específica.

Os relacionamentos, atributos e restrições descritos nesta documentação refletem a implementação atual do banco de dados.

