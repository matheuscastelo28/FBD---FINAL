--Scripty 2. final 

SET client_encoding = 'UTF8';

INSERT INTO usuario (nome, email, senha, perfil, cidade, telefone, ativo, data_cadastro) VALUES
('Ana Beatriz Lima',  'ana.lima@example.com',   'hash_fake_01', 'administrador', 'Quixadá',      '88999110001', TRUE, '2026-01-10'),
('Bruno Carvalho',    'bruno.carv@example.com', 'hash_fake_02', 'moderador',     'Quixadá',      '88999110002', TRUE, '2026-01-15'),
('Carla Menezes',     'carla.men@example.com',  'hash_fake_03', 'moderador',     'Quixeramobim', '88999110003', TRUE, '2026-01-20'),
('Diego Albuquerque', 'diego.alb@example.com',  'hash_fake_04', 'representante', 'Quixadá',      '88999110004', TRUE, '2026-02-01'),
('Eduarda Souza',     'eduarda.s@example.com',  'hash_fake_05', 'cidadao',       'Quixadá',      '88999110005', TRUE, '2026-02-10'),
('Felipe Rocha',      'felipe.r@example.com',   'hash_fake_06', 'cidadao',       'Quixadá',      NULL,          TRUE, '2026-02-12'),
('Gabriela Nogueira', 'gabi.nog@example.com',   'hash_fake_07', 'cidadao',       'Banabuiú',     '88999110007', TRUE, '2026-03-03'),
('Hugo Pereira',      'hugo.per@example.com',   'hash_fake_08', 'cidadao',       'Quixeramobim', '88999110008', TRUE, '2026-03-18');

INSERT INTO categoria (nome, descricao) VALUES
('Descarte irregular de lixo', 'Lixo, entulho ou resíduos descartados em local inadequado'),
('Desmatamento',               'Retirada ilegal de vegetação nativa'),
('Poluição da água',           'Esgoto, resíduos ou produtos contaminando rios e açudes'),
('Queimada',                   'Fogo em vegetação ou resíduos'),
('Maus-tratos a animais',      'Abandono ou agressão a animais silvestres e domésticos'),
('Poluição sonora',            'Ruído excessivo em áreas de preservação ou residenciais');

INSERT INTO localizacao (rua, numero, bairro, complemento, cidade, estado, cep, ponto_referencia, latitude, longitude) VALUES
('Rua Sete de Setembro', '120', 'Centro',            NULL,    'Quixadá',      'CE', '63900000', 'Próximo à praça central',       -4.971400, -39.015300),
('Av. Plácido Castelo',  'S/N', 'Campo Novo',        NULL,    'Quixadá',      'CE', '63900100', 'Margem do açude Cedro',         -4.965000, -39.020000),
('Rua das Palmeiras',    '45',  'Planalto Renascer', 'Fundos','Quixadá',      'CE', '63900200', NULL,                            NULL,      NULL),
('Estrada do Monólito',  'S/N', 'Zona Rural',        NULL,    'Quixadá',      'CE', '63900300', 'Perto do Monólito Santa Maria', -4.940000, -39.050000),
('Rua João Paulo II',    '300', 'Centro',            NULL,    'Quixeramobim', 'CE', '63800000', 'Em frente ao mercado',          -5.199000, -39.292000),
('Rua da Serra',         '10',  'Centro',            NULL,    'Banabuiú',     'CE', '63960000', 'Próximo ao rio Banabuiú',       -5.306000, -38.918000);

INSERT INTO orgao (nome, tipo, cidade_atuacao, email, telefone) VALUES
('Secretaria Municipal de Meio Ambiente de Quixadá', 'Secretaria municipal', 'Quixadá',      'meioambiente.quixada@example.com',      '8830000001'),
('Superintendência Estadual do Meio Ambiente',       'Órgão estadual',       'Quixadá',      'sema.regional@example.com',             '8830000002'),
('Secretaria de Meio Ambiente de Quixeramobim',      'Secretaria municipal', 'Quixeramobim', 'meioambiente.quixeramobim@example.com', NULL),
('Corpo de Bombeiros - 8ª Companhia',                'Defesa civil',         'Quixadá',      NULL,                                    '193');

INSERT INTO ocorrencia (titulo, descricao, data_fato, hora_fato, data_registro, situacao, id_usuario, id_categoria, id_localizacao) VALUES
('Lixo acumulado na calçada',       'Montes de lixo doméstico há mais de uma semana na calçada.',       '2026-10-02', '08:30', '2026-10-02 09:10', 'Registrada',  5, 1, 1),
('Esgoto correndo para o açude',    'Cano rompido despejando esgoto na margem do açude.',               '2026-10-05', '15:00', '2026-10-05 16:20', 'Registrada',  6, 3, 2),
('Desmatamento em área de mata',    'Retirada de árvores com máquinas em terreno próximo ao bairro.',   '2026-10-08', '07:15', '2026-10-08 10:00', 'Em análise',  7, 2, 3),
('Entulho jogado na estrada',       'Caminhão despejando entulho na estrada rural.',                    '2026-10-10', '18:40',
