-- Inserções na tabela PLANO
INSERT INTO plano (nome_plano, valor_mensal, limite_horas, categoria) VALUES 
('Basico', 150.00, 20, 'Individual'),
('Premium-Bronze', 350.00, 60, 'Individual'),
('Premium-Silver', 600.00, 160, 'Dedicado'),
('Premium-Gold', 1200.00, 100, 'Corporativo');

-- Inserções na tabela CLIENTE (Garantindo clientes sem reservas para cumprir a regra de negócio)
INSERT INTO cliente(nome, cpf, email, telefone, data_cadastro) VALUES
('Ana Silva', '111.111.111-11', 'ana.silva@email.com', '(14) 98888-1111', '2026-01-10'),
('Bruno Costa', '222.222.222-22', 'bruno.costa@email.com', '(14) 98888-2222', '2026-01-15'),
('Pedro Souza', '333.333.333-33', 'carlos.souza@email.com', '(14) 98888-3333', '2026-02-01');

-- Inserções na tabela HISTORICO_ASSINATURA
INSERT INTO historico_assinatura (id_cliente, id_plano, data_inicio) VALUES 
(1, 1, '2026-01-10'),
(2, 2, '2026-01-15'),
(3, 3, '2026-02-01'),
(4, 4, '2026-02-10'),
(5, 5, '2026-02-20');

-- Inserções na tabela SALA (Garantindo salas não utilizadas para cumprir a regra de negócio)
INSERT INTO sala (nome_sala, capacidade, localizacao, tipo_sala) VALUES 
('Sala Criatividade A', 4, 'Bloco A - 1º Andar', 'Reunião'),
('Auditório Principal', 50, 'Bloco B - Térreo', 'Treinamento'),
('Sala Executiva Alpha', 6, 'Bloco A - 2º Andar', 'Privativa'),
('Sala Focus B', 2, 'Bloco A - 1º Andar', 'Reunião'),
('Lounge', 15, 'Bloco C - 3º Andar', 'Treinamento');

-- Inserções na tabela RESERVA (Apenas os clientes 1, 2 e 3 realizam reservas nas salas 1, 2 e 3)
INSERT INTO reserva (id_cliente, id_sala, data_reserva, horario_inicio, horario_termino, status_reserva, valor_total) VALUES 
(1, 1, '2026-05-20', '09:00:00', '11:00:00', 'Confirmada', 100.00),
(2, 2, '2026-05-21', '14:00:00', '17:00:00', 'Confirmada', 450.00),
(3, 3, '2026-05-22', '10:00:00', '12:00:00', 'Pendente', 180.00),
(1, 2, '2026-05-23', '09:00:00', '12:00:00', 'Confirmada', 450.00),
(2, 1, '2026-05-24', '15:00:00', '16:00:00', 'Cancelada', 50.00);

-- Inserções na tabela SERVICO_ADICIONAL (Garantindo serviços não utilizados no momento)
INSERT INTO servico_adicional (nome_servico, descricao, valor_unitario, disponibilidade) VALUES 
('Café Expresso Premium', 'Cápsula de café gourmet variado', 5.00, TRUE),
('Impressão P&B A4', 'Folha de impressão em preto e branco', 0.50, TRUE),
('Projetor 4K', 'Locação de projetor de alta definição por hora', 25.00, TRUE);


-- Inserções na tabela ITEM_RESERVA_SERVICO
INSERT INTO item_reserva_servico (id_reserva, id_servico, quantidade, valor_cobrado_momento) VALUES 
(1, 1, 3, 5.00), -- 3 Cafés na reserva 1
(1, 2, 10, 0.50), -- 10 Impressões na reserva 1
(2, 3, 3, 25.00), -- 3 horas de Projetor na reserva 2
(2, 4, 1, 30.00), -- 1 Diária de Estacionamento na reserva 2
(3, 1, 2, 5.00); -- 2 Cafés na reserva 3

-- --------------------------------------------------------------------------------------------------
-- REQUISITO: Deletando ao menos 2 registros da Tabela
-- --------------------------------------------------------------------------------------------------

-- Exclusão de 2 registros específicos da tabela ITEM_RESERVA_SERVICO
DELETE FROM item_reserva_servico WHERE id_item IN (4, 5);

-- Exclusão de 2 registros específicos da tabela HISTORICO_ASSINATURA
DELETE FROM historico_assinatura WHERE id_historico IN (4, 5);