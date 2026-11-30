
CREATE DATABASE IF NOT EXISTS barbearia
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;
USE barbearia;


CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    email VARCHAR(190) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    status ENUM('cliente', 'admin') NOT NULL DEFAULT 'cliente',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_users_email (email)
);

CREATE TABLE IF NOT EXISTS servicos (
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
descricao VARCHAR(500) NULL,
duracao_minutos INT UNSIGNED NOT NULL,
preco DECIMAL(10,2) NOT NULL,
ativo BOOLEAN NOT NULL DEFAULT TRUE,
created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
UNIQUE KEY uq_services_nome (nome),
CONSTRAINT chk_servico_duracao
	CHECK (duracao_minutos > 0),
CONSTRAINT chk_servico_preco
	CHECK (preco >= 0)
);

CREATE TABLE IF NOT EXISTS agendamentos (
id INT AUTO_INCREMENT PRIMARY KEY,
usuario_id INT NOT NULL,
servico_id INT NOT NULL,
data_agendamento DATETIME NOT NULL,
status ENUM('confirmado', 'completado', 'cancelado')
	NOT NULL DEFAULT 'confirmado',
notas VARCHAR(500) NULL,
created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
	ON UPDATE CURRENT_TIMESTAMP,
KEY idx_agendamentos_data_status (data_agendamento, status),
KEY idx_agendamentos_usuario_data (usuario_id, data_agendamento),
CONSTRAINT fk_agendamentos_usuario
	FOREIGN KEY (usuario_id)
	REFERENCES usuarios(id)
	ON DELETE CASCADE,
CONSTRAINT fk_agendamentos_servico
	FOREIGN KEY (servico_id)
	REFERENCES servicos(id)
	ON DELETE RESTRICT
);


INSERT INTO servicos (nome, descricao, duracao_minutos, preco) VALUES
('Corte clássico', 'Corte na tesoura ou máquina, finalizado com cuidado.', 40, 45.00),
('Barba', 'Modelagem e acabamento de barba.', 30, 35.00),
('Corte + barba', 'Corte completo com acabamento de barba.', 60, 70.00)
ON DUPLICATE KEY UPDATE
    descricao = VALUES(descricao),
    duracao_minutos = VALUES(duracao_minutos),
    preco = VALUES(preco);
    
    
select * from usuarios;

select * from agendamentos;

USE barbearia;

UPDATE usuarios
SET perfil = 'administrador'
WHERE email = 'david@gmail.com';