
# Modelagem do Banco de Dados — Sistema de Gestão de Saúde (SGS)

## 1. Sobre a modelagem

Nesta parte do projeto, organizei as informações que seriam utilizadas no Sistema de Gestão de Saúde.

A ideia foi separar os dados em tabelas para facilitar o armazenamento e evitar que todas as informações ficassem misturadas em um único lugar.

O banco foi desenvolvido no MySQL e atualmente possui oito tabelas, que se relacionam para organizar os dados dos pacientes, médicos, consultas e outras informações da rede de saúde.

## 2. Tabelas do projeto

O banco de dados possui as seguintes tabelas:

### 2.1 Unidade de Saúde
Guarda as informações das unidades de saúde, como nome, tipo, endereço e telefone.

### 2.2 Especialidade
Armazena as especialidades médicas disponíveis, como as áreas de atuação dos médicos.

### 2.3 Convênio
Guarda os dados dos convênios utilizados nos atendimentos.

### 2.4 Paciente
Armazena os dados dos pacientes, como nome, data de nascimento, telefone, e-mail e endereço.

### 2.5 Médico
Registra as informações dos médicos, como nome, CRM, telefone, e-mail e a unidade de saúde em que trabalham.

### 2.6 Médico Especialidade
Essa tabela faz a ligação entre os médicos e as especialidades. Ela permite que um médico tenha mais de uma especialidade e que uma especialidade esteja relacionada a vários médicos.

### 2.7 Consulta
Registra os atendimentos realizados ou agendados, relacionando o paciente, o médico, a unidade de saúde e o convênio, quando houver.

### 2.8 Prontuário
Armazena as informações clínicas relacionadas a uma consulta, como diagnóstico, queixa principal, conduta e observações.

## 3. Relacionamentos entre as tabelas

Durante a criação do banco, utilizei relacionamentos para conectar as informações das diferentes tabelas.

Os principais relacionamentos são:

- Uma unidade de saúde pode ter vários médicos.
- Um médico pode possuir várias especialidades, e uma especialidade pode estar relacionada a vários médicos.
- Um paciente pode realizar várias consultas.
- Um médico pode realizar várias consultas.
- Uma unidade de saúde pode registrar várias consultas.
- Um convênio pode estar relacionado a várias consultas. Também existem consultas sem convênio.
- Uma consulta pode ter um prontuário, mas também pode não possuir nenhum.

Esses relacionamentos permitem que as informações sejam conectadas e consultadas sem precisar repetir todos os dados em cada tabela.

## 4. Chaves primárias e estrangeiras

No projeto, utilizei chaves primárias e estrangeiras para organizar e relacionar os registros.

A chave primária (PK) serve para identificar cada registro de uma tabela. Por exemplo, o `id_paciente` identifica cada paciente cadastrado.

A chave estrangeira (FK) é utilizada para relacionar uma tabela com outra. Por exemplo, na tabela consulta, o `id_paciente` indica a qual paciente aquele atendimento pertence.

Também utilizei uma chave primária composta na tabela `medico_especialidade`, formada pelos campos `id_medico` e `id_especialidade`.

## 5. Como ficou a modelagem

A modelagem foi organizada de acordo com as oito tabelas que foram criadas no banco de dados.

Cada tabela possui uma função específica e os relacionamentos permitem conectar os dados de pacientes, médicos, unidades, especialidades, convênios, consultas e prontuários.

O prontuário está ligado diretamente à consulta. Dessa forma, as informações clínicas ficam relacionadas ao atendimento correspondente.

## 6. Considerações finais

A criação da modelagem foi uma parte importante do projeto, pois ajudou a organizar as informações antes e durante a implementação do banco de dados.

Com ela, consegui entender melhor como as tabelas se relacionam e como utilizar as chaves primárias e estrangeiras para manter os dados organizados.

A estrutura apresentada corresponde às oito tabelas implementadas atualmente no Sistema de Gestão de Saúde.
