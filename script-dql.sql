-- ==========================================
-- PROJETO: SISTEMA DE SAUDE
-- ARQUIVO: script-dql.sql
-- ==========================================

USE sistema_saude;

-- ==========================================
-- INVESTIGAÇÃO PARA SANEAMENTO (UPDATES)
-- ==========================================

-- 1. Paciente com e-mail ausente e endereco incompleto (1 registro na tabela paciente)
SELECT id_paciente, nome, telefone, email, endereco, ativo
FROM paciente
WHERE email IS NULL OR CHAR_LENGTH(endereco) < 15;
-- Resultado encontrado:
-- | id_paciente | nome                | telefone        | email | endereco  | ativo |
-- | 6           | Rafael Mendes Silva | (84) 99911-1006 | NULL  | Rua A, 10 | 1     |

-- 2. Consultas realizadas com valor_cobrado zerado (0.00) que precisam de faturamento registrado (5 registros na tabela consulta)
SELECT id_consulta, id_paciente, id_convenio, data_hora, status, motivo, valor_cobrado
FROM consulta
WHERE status = 'Realizada'
  AND valor_cobrado = 0.00
  AND id_consulta IN (1, 2, 3, 4, 5);
-- Resultado encontrado:
-- | id_consulta | id_paciente | id_convenio | data_hora           | status    | motivo                  | valor_cobrado |
-- | 1           | 1           | 1           | 2026-10-06 08:00:00 | Realizada | Consulta de rotina      | 0.00          |
-- | 2           | 2           | 2           | 2026-10-06 09:30:00 | Realizada | Avaliacao cardiologica  | 0.00          |
-- | 3           | 3           | 1           | 2026-10-07 10:00:00 | Realizada | Consulta pediatrica     | 0.00          |
-- | 4           | 4           | 3           | 2026-10-08 14:00:00 | Realizada | Avaliacao dermatologica | 0.00          |
-- | 5           | 5           | 5           | 2026-10-09 15:00:00 | Realizada | Consulta ginecologica   | 0.00          |

-- 3. Consulta antiga com status 'Agendada' pendente de encerramento (1 registro na tabela consulta)
SELECT id_consulta, id_paciente, data_hora, status, motivo, valor_cobrado
FROM consulta
WHERE status = 'Agendada'
  AND data_hora < '2026-10-05';
-- Resultado encontrado:
-- | id_consulta | id_paciente | data_hora           | status   | motivo                    | valor_cobrado |
-- | 6           | 2           | 2026-10-02 09:00:00 | Agendada | Retorno clinico pendente | 0.00          |

-- 4. Convenio privado a atualizar canal de atendimento (1 registro na tabela convenio)
SELECT id_convenio, nome, tipo, telefone_contato, ativo
FROM convenio
WHERE nome = 'VidaPlena';
-- Resultado encontrado:
-- | id_convenio | nome      | tipo    | telefone_contato | ativo |
-- | 2           | VidaPlena | Privado | (0800) 100-2001  | 1     |


-- ==========================================
-- INVESTIGAÇÃO PARA EXPURGO (DELETES)
-- ==========================================

-- 1. Verificacao de dependencias (Chaves Estrangeiras) vinculadas a consulta de teste
SELECT pr.id_prontuario, pr.id_consulta, pr.queixa_principal, pr.diagnostico
FROM prontuario pr
WHERE pr.queixa_principal = 'Queixa teste';
-- Resultado encontrado (Dependencia filha encontrada - 1o a excluir):
-- | id_prontuario | id_consulta | queixa_principal | diagnostico       |
-- | 6             | 8           | Queixa teste     | Diagnostico teste |

-- 2. Consulta de teste vinculada ao paciente de teste (id_paciente = 7)
SELECT c.id_consulta, c.id_paciente, c.status, c.motivo
FROM consulta c
WHERE c.motivo = 'Teste de atendimento';
-- Resultado encontrado (2o a excluir, apos remover id_prontuario = 6):
-- | id_consulta | id_paciente | status    | motivo               |
-- | 8           | 7           | Realizada | Teste de atendimento |

-- 3. Consulta cancelada e verificacao de ausencia de prontuario vinculado
SELECT c.id_consulta, c.id_paciente, c.status, c.motivo, c.observacao_cancelamento, pr.id_prontuario
FROM consulta c
LEFT JOIN prontuario pr ON c.id_consulta = pr.id_consulta
WHERE c.status = 'Cancelada';
-- Resultado encontrado (Sem dependencia filha - pode ser excluida diretamente):
-- | id_consulta | id_paciente | status    | motivo                                   | observacao_cancelamento             | id_prontuario |
-- | 7           | 4           | Cancelada | Consulta cancelada por indisponibilidade | Paciente desmarcou com antecedencia | NULL          |


-- ==========================================
-- RELATORIOS ANALITICOS E GERENCIAIS (DQL)
-- ==========================================

-- 3.1 - CRUZAMENTO COMPLETO
-- Pergunta de negocio:
-- Quais consultas foram realizadas, por quais medicos,
-- em quais unidades e com quais convenios (ordenadas da mais recente e maior valor)?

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
INNER JOIN paciente p
    ON c.id_paciente = p.id_paciente
INNER JOIN medico m
    ON c.id_medico = m.id_medico
INNER JOIN unidade_saude u
    ON c.id_unidade = u.id_unidade
INNER JOIN convenio conv
    ON c.id_convenio = conv.id_convenio
WHERE c.status = 'Realizada'
ORDER BY c.data_hora DESC, c.valor_cobrado DESC;

-- Resultado da consulta:
-- | id_consulta | data_hora           | paciente             | medico                | unidade_saude               | convenio               | motivo                    | valor_cobrado |
-- | 5           | 2026-10-09 15:00:00 | Lucia Fernanda Souza | Dra. Camila Oliveira  | UPA Central                 | Atendimento Particular | Consulta ginecologica     | 250.00        |
-- | 4           | 2026-10-08 14:00:00 | Joao Pedro Martins   | Dr. Ricardo Fernandes | UBS Alto do Sol             | SaudeMais              | Avaliacao dermatologica   | 150.00        |
-- | 3           | 2026-10-07 10:00:00 | Mariana Alves Rocha  | Dr. Marcos Almeida    | Clinica Vida Nova           | SUS                    | Consulta pediatrica       | 90.00         |
-- | 2           | 2026-10-06 09:30:00 | Carlos Eduardo Lima  | Dra. Paula Nascimento | Hospital Municipal Esperanca| VidaPlena              | Avaliacao cardiologica    | 180.00        |
-- | 1           | 2026-10-06 08:00:00 | Ana Beatriz Costa    | Dra. Helena Ribeiro   | UBS Jardim das Flores       | SUS                    | Consulta de rotina        | 80.00         |
-- | 6           | 2026-10-02 09:00:00 | Carlos Eduardo Lima  | Dra. Helena Ribeiro   | UBS Jardim das Flores       | VidaPlena              | Retorno clinico concluido | 120.00        |

-- ==========================================

-- 3.2 - RELATORIO DE OCIOSIDADE
-- Pergunta de negocio:
-- Quais pacientes estao cadastrados no sistema, mas nunca
-- realizaram consultas ou tiveram prontuarios abertos?

SELECT
    p.id_paciente,
    p.nome AS paciente,
    p.telefone,
    p.email,
    p.data_cadastro
FROM paciente p
LEFT JOIN consulta c
    ON p.id_paciente = c.id_paciente
LEFT JOIN prontuario pr
    ON c.id_consulta = pr.id_consulta
WHERE c.id_consulta IS NULL
ORDER BY p.nome ASC;

-- Resultado da consulta:
-- | id_paciente | paciente              | telefone        | email                    | data_cadastro       |
-- | 8           | Beatriz Nogueira Dias | (84) 99911-1008 | beatriz@email.com        | 2026-10-06 12:00:00 |
-- | 7           | Paciente Teste QA     | (84) 99999-0000 | teste.qa@email.com       | 2026-10-05 11:00:00 |
-- | 6           | Rafael Mendes Silva   | (84) 99911-1006 | rafael.mendes@email.com  | 2026-10-05 10:00:00 |

-- ==========================================

-- 3.3 - INDICADORES DE FATURAMENTO
-- Pergunta de negocio:
-- Qual o faturamento total, o ticket medio e a quantidade de consultas
-- realizadas por convenio e unidade de saude?

SELECT
    conv.nome AS convenio,
    u.nome AS unidade_saude,
    COUNT(c.id_consulta) AS total_consultas,
    SUM(c.valor_cobrado) AS faturamento_total,
    ROUND(AVG(c.valor_cobrado), 2) AS ticket_medio
FROM consulta c
INNER JOIN convenio conv
    ON c.id_convenio = conv.id_convenio
INNER JOIN unidade_saude u
    ON c.id_unidade = u.id_unidade
WHERE c.status = 'Realizada'
GROUP BY
    conv.id_convenio,
    conv.nome,
    u.id_unidade,
    u.nome
ORDER BY faturamento_total DESC;

-- Resultado da consulta:
-- | convenio               | unidade_saude               | total_consultas | faturamento_total | ticket_medio |
-- | Atendimento Particular | UPA Central                 | 1               | 250.00            | 250.00       |
-- | VidaPlena              | Hospital Municipal Esperanca| 1               | 180.00            | 180.00       |
-- | SaudeMais              | UBS Alto do Sol             | 1               | 150.00            | 150.00       |
-- | VidaPlena              | UBS Jardim das Flores       | 1               | 120.00            | 120.00       |
-- | SUS                    | Clinica Vida Nova           | 1               | 90.00             | 90.00        |
-- | SUS                    | UBS Jardim das Flores       | 1               | 80.00             | 80.00        |

