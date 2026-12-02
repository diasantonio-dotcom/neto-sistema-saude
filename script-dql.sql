USE sistema_saude;

-- ==========================================
-- INVESTIGAÇÃO PARA SANEAMENTO (UPDATES)
-- ==========================================

-- 1. Pacientes com e-mail ausente ou endereco incompleto/de teste (2 registos na tabela paciente)
SELECT id_paciente, nome, telefone, email, endereco, ativo
FROM paciente
WHERE email IS NULL OR CHAR_LENGTH(endereco) < 15;
-- Resultado encontrado:
-- id_paciente = 1 | nome = 'Ana Beatriz Costa' | telefone = '(84) 99911-1006' | email = NULL | endereco = 'Rua A, 10' | ativo = 1
-- id_paciente = 2 | nome = 'Carlos Eduardo Lima' | telefone = '(84) 99999-0000' | email = 'teste.qa@email.com' | endereco = 'Rua Teste, 00' | ativo = 0

-- 2. Consultas realizadas com valor_cobrado zerado (0.00) que precisam de faturamento registado (4 registos na tabela consulta)
SELECT id_consulta, id_paciente, id_convenio, data_hora, status, motivo, valor_cobrado
FROM consulta
WHERE status = 'Realizada'
  AND valor_cobrado = 0.00
  AND id_consulta IN (1, 2, 3, 4);
-- Resultado encontrado:
-- id_consulta = 1 | id_paciente = 1 | id_convenio = 1 | data_hora = '2026-10-06 08:00:00' | status = 'Realizada' | motivo = 'Consulta de rotina' | valor_cobrado = 0.00
-- id_consulta = 2 | id_paciente = 2 | id_convenio = 2 | data_hora = '2026-10-06 09:30:00' | status = 'Realizada' | motivo = 'Avaliacao cardiologica' | valor_cobrado = 0.00
-- id_consulta = 3 | id_paciente = 3 | id_convenio = 1 | data_hora = '2026-10-07 10:00:00' | status = 'Realizada' | motivo = 'Consulta pediatrica' | valor_cobrado = 0.00
-- id_consulta = 4 | id_paciente = 4 | id_convenio = 3 | data_hora = '2026-10-08 14:00:00' | status = 'Realizada' | motivo = 'Avaliacao dermatologica' | valor_cobrado = 0.00

-- 3. Consulta antiga com status 'Agendada' pendente de encerramento (1 registo na tabela consulta)
SELECT id_consulta, id_paciente, data_hora, status, motivo, valor_cobrado
FROM consulta
WHERE status = 'Agendada'
  AND data_hora < '2026-10-05';
-- Resultado encontrado:
-- id_consulta = 6 | id_paciente = 2 | data_hora = '2026-10-02 09:00:00' | status = 'Agendada' | motivo = 'Retorno clinico pendente' | valor_cobrado = 0.00

-- 4. Convenio privado a atualizar canal de atendimento (1 registo na tabela convenio)
SELECT id_convenio, nome, tipo, telefone_contato, ativo
FROM convenio
WHERE nome = 'VidaPlena';
-- Resultado encontrado:
-- id_convenio = 2 | nome = 'VidaPlena' | tipo = 'Privado' | telefone_contato = '(0800) 100-2001' | ativo = 1

-- ==========================================
-- INVESTIGAÇÃO PARA EXPURGO (DELETES)
-- ==========================================

-- 1. Prontuario de teste vinculado a consulta de teste (tabela filha - 1o a excluir)
SELECT pr.id_prontuario, pr.id_consulta, pr.queixa_principal, pr.diagnostico
FROM prontuario pr
WHERE pr.queixa_principal = 'Queixa teste';
-- Resultado encontrado:
-- id_prontuario = 6 | id_consulta = 8 | queixa_principal = 'Queixa teste' | diagnostico = 'Diagnostico teste'

-- 2. Consulta de teste vinculada ao paciente de teste (tabela intermediaria - 2o a excluir)
SELECT c.id_consulta, c.id_paciente, c.status, c.motivo
FROM consulta c
WHERE c.motivo = 'Teste de atendimento';
-- Resultado encontrado:
-- id_consulta = 8 | id_paciente = 2 | status = 'Realizada' | motivo = 'Teste de atendimento'

-- 3. Consulta cancelada sem prontuario vinculado (para expurgo)
SELECT c.id_consulta, c.id_paciente, c.status, c.motivo, c.observacao_cancelamento
FROM consulta c
WHERE c.status = 'Cancelada';
-- Resultado encontrado:
-- id_consulta = 7 | id_paciente = 4 | status = 'Cancelada' | motivo = 'Consulta cancelada por indisponibilidade' | observacao_cancelamento = 'Paciente desmarcou com antecedencia'


USE sistema_saude;

-- ==========================================
-- RELATORIOS ANALITICOS E GERENCIAIS (DQL)
-- ==========================================

-- 1. Historico completo de consultas realizadas (INNER JOIN entre 4 tabelas)
SELECT
    c.id_consulta,
    c.data_hora,
    p.nome AS paciente,
    m.nome AS medico,
    u.nome AS unidade_saude,
    conv.nome AS convenio,
    c.motivo,
    c.valor_cobrado
FROM consulta c
INNER JOIN paciente p ON c.id_paciente = p.id_paciente
INNER JOIN medico m ON c.id_medico = m.id_medico
INNER JOIN unidade_saude u ON c.id_unidade = u.id_unidade
INNER JOIN convenio conv ON c.id_convenio = conv.id_convenio
WHERE c.status = 'Realizada'
ORDER BY c.data_hora ASC;

-- 2. Faturamento total e ticket medio por convenio (GROUP BY + SUM + AVG + COUNT)
SELECT
    conv.nome AS convenio,
    conv.tipo AS tipo_convenio,
    COUNT(c.id_consulta) AS total_consultas,
    SUM(c.valor_cobrado) AS faturamento_total,
    ROUND(AVG(c.valor_cobrado), 2) AS ticket_medio
FROM consulta c
INNER JOIN convenio conv ON c.id_convenio = conv.id_convenio
WHERE c.status = 'Realizada'
GROUP BY conv.id_convenio, conv.nome, conv.tipo
ORDER BY faturamento_total DESC;

-- 3. Produtividade e receita gerada por medico e sua especialidade principal
SELECT
    m.nome AS medico,
    m.crm,
    e.nome AS especialidade,
    u.nome AS unidade_lotacao,
    COUNT(c.id_consulta) AS consultas_realizadas,
    COALESCE(SUM(c.valor_cobrado), 0.00) AS receita_gerada
FROM medico m
INNER JOIN unidade_saude u ON m.id_unidade = u.id_unidade
LEFT JOIN medico_especialidade me ON m.id_medico = me.id_medico AND me.principal = TRUE
LEFT JOIN especialidade e ON me.id_especialidade = e.id_especialidade
LEFT JOIN consulta c ON m.id_medico = c.id_medico AND c.status = 'Realizada'
GROUP BY m.id_medico, m.nome, m.crm, e.nome, u.nome
ORDER BY consultas_realizadas DESC, receita_gerada DESC;

-- 4. Pacientes ativos e quantidade de atendimentos realizados (LEFT JOIN + HAVING)
SELECT
    p.id_paciente,
    p.nome AS paciente,
    p.email,
    COUNT(c.id_consulta) AS total_atendimentos,
    COALESCE(SUM(c.valor_cobrado), 0.00) AS total_investido
FROM paciente p
LEFT JOIN consulta c ON p.id_paciente = c.id_paciente AND c.status = 'Realizada'
WHERE p.ativo = TRUE
GROUP BY p.id_paciente, p.nome, p.email
HAVING COUNT(c.id_consulta) >= 1
ORDER BY total_atendimentos DESC, p.nome ASC;

-- 5. Prontuarios clinicos emitidos por unidade de saude
SELECT
    u.nome AS unidade_saude,
    u.tipo AS tipo_unidade,
    COUNT(pr.id_prontuario) AS total_prontuarios,
    MIN(pr.data_registro) AS primeiro_registro,
    MAX(pr.data_registro) AS ultimo_registro
FROM unidade_saude u
LEFT JOIN consulta c ON u.id_unidade = c.id_unidade
LEFT JOIN prontuario pr ON c.id_consulta = pr.id_consulta
GROUP BY u.id_unidade, u.nome, u.tipo
ORDER BY total_prontuarios DESC;
