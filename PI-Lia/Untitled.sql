DROP DATABASE IF EXISTS liadb_pi;
CREATE DATABASE liadb_pi;
USE liadb_pi;

-- Tipos de doação
CREATE TABLE tipos_doacao (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT
);

-- Beneficiários
CREATE TABLE beneficiarios (
    rg VARCHAR(20) PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14),
    data_nasc DATE,
    nome_retirada VARCHAR(100),

    -- Endereço
    situacao_residencial VARCHAR(10), -- com | sem
    cep VARCHAR(12),
    bairro VARCHAR(100),
    rua VARCHAR(100),
    numero VARCHAR(20),
    complemento VARCHAR(100),

    -- Telefone
    situacao_telefone VARCHAR(10), -- com | sem
    telefone VARCHAR(20)
);

-- Doações
CREATE TABLE doacoes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    rg_beneficiario VARCHAR(20),
    tipo_id INT,
    data DATE,

    FOREIGN KEY (rg_beneficiario) REFERENCES beneficiarios(rg) ON DELETE RESTRICT,
    FOREIGN KEY (tipo_id) REFERENCES tipos_doacao(id) ON DELETE RESTRICT
);