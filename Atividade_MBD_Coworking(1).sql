drop database connecthub_coworking;

-- Criação do Banco de Dados
CREATE DATABASE connecthub_coworking;
USE connecthub_coworking;

-- 1. Criação da tabela PLANO
CREATE TABLE plano (
    id_plano INT AUTO_INCREMENT,
    nome_plano VARCHAR(50) NOT NULL,
    valor_mensal DECIMAL(10,2) NOT NULL,
    limite_horas INT NOT NULL,
    categoria VARCHAR(30) NOT NULL,
    CONSTRAINT pk_plano PRIMARY KEY (id_plano)
);

-- 2. Criação da tabela CLIENTE
CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    telefone VARCHAR(15),
    data_cadastro DATE NOT NULL,
    CONSTRAINT pk_cliente PRIMARY KEY (id_cliente)
);

-- 3. Criação da tabela HISTORICO_ASSINATURA (Relacionamento N:M)
CREATE TABLE historico_assinatura (
    id_historico INT AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    id_plano INT NOT NULL,
    data_inicio DATE NOT NULL,
    CONSTRAINT pk_historico PRIMARY KEY (id_historico),
    CONSTRAINT fk_historico_cliente FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente) ON DELETE CASCADE,
    CONSTRAINT fk_historico_plano FOREIGN KEY (id_plano) REFERENCES plano(id_plano)
);

-- 4. Criação da tabela SALA
CREATE TABLE sala (
    id_sala INT AUTO_INCREMENT,
    nome_sala VARCHAR(50) NOT NULL,
    capacidade INT NOT NULL,
    localizacao VARCHAR(100) NOT NULL,
    tipo_sala VARCHAR(50) NOT NULL,
    CONSTRAINT pk_sala PRIMARY KEY (id_sala)
);

-- 5. Criação da tabela RESERVA
CREATE TABLE reserva (
    id_reserva INT AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    id_sala INT NOT NULL,
    data_reserva DATE NOT NULL,
    horario_inicio TIME NOT NULL,
    horario_termino TIME NOT NULL,
    status_reserva VARCHAR(20) NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_reserva PRIMARY KEY (id_reserva),
    CONSTRAINT fk_reserva_cliente FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente) ON DELETE CASCADE,
    CONSTRAINT fk_reserva_sala FOREIGN KEY (id_sala) REFERENCES sala(id_sala)
);

-- 6. Criação da tabela SERVICO_ADICIONAL
CREATE TABLE servico_adicional (
    id_servico INT AUTO_INCREMENT,
    nome_servico VARCHAR(50) NOT NULL,
    descricao TEXT,
    valor_unitario DECIMAL(10,2) NOT NULL,
    disponibilidade BOOLEAN NOT NULL,
    CONSTRAINT pk_servico PRIMARY KEY (id_servico)
);

-- 7. Criação da tabela ITEM_RESERVA_SERVICO (Relacionamento N:M) Tabela que será excluída e recriada
CREATE TABLE item_reserva_servico (
    id_item INT AUTO_INCREMENT,
    id_reserva INT NOT NULL,
    id_servico INT NOT NULL,
    quantidade INT NOT NULL,
    valor_cobrado_momento DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_item PRIMARY KEY (id_item),
    CONSTRAINT fk_item_reserva FOREIGN KEY (id_reserva) REFERENCES reserva(id_reserva) ON DELETE CASCADE,
    CONSTRAINT fk_item_servico FOREIGN KEY (id_servico) REFERENCES servico_adicional(id_servico)
);

-- ------------------------------------------------------------------------------
-- REQUISITO: Exclusão de uma tabela e recriação posterior
-- ------------------------------------------------------------------------------
DROP TABLE item_reserva_servico;

-- Recriando a tabela excluída
CREATE TABLE item_reserva_servico (
    id_item INT AUTO_INCREMENT,
    id_reserva INT NOT NULL,
    id_servico INT NOT NULL,
    quantidade INT NOT NULL,
    valor_cobrado_momento DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_item PRIMARY KEY (id_item),
    CONSTRAINT fk_item_reserva FOREIGN KEY (id_reserva) REFERENCES reserva(id_reserva) ON DELETE CASCADE,
    CONSTRAINT fk_item_servico FOREIGN KEY (id_servico) REFERENCES servico_adicional(id_servico)
);

-- --------------------------------------------------------------------------------------------------
-- REQUISITO: Alteração de, ao menos, duas tabelas (ALTER TABLE)
-- --------------------------------------------------------------------------------------------------

-- Alteração 1: Adicionando coluna 'observacoes' na tabela RESERVA
ALTER TABLE reserva ADD COLUMN observacoes VARCHAR(255);

-- Alteração 2: Modificando o tamanho da coluna 'nome_plano' na tabela PLANO
ALTER TABLE plano MODIFY COLUMN nome_plano VARCHAR(100) NOT NULL;
