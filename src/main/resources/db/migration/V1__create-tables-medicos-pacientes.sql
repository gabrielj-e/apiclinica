CREATE TABLE medicos (
    id BIGINT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    crm VARCHAR(20) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    especialidade VARCHAR(100) NOT NULL,
    ativo TINYINT(1) DEFAULT 1, -- Coluna para exclusão lógica
    endereco_id BIGINT NOT NULL, -- Chave estrangeira para o endereço
    PRIMARY KEY(id),
    FOREIGN KEY(endereco_id) REFERENCES enderecos(id)
);

CREATE TABLE pacientes (
    id BIGINT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    ativo TINYINT(1) DEFAULT 1, -- Coluna para exclusão lógica
    endereco_id BIGINT NOT NULL, -- Chave estrangeira para o endereço
    PRIMARY KEY(id),
    FOREIGN KEY(endereco_id) REFERENCES enderecos(id)
);

