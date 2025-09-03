.open eventos.db

PRAGMA foreign_keys = ON;

-- Tabela Participante
CREATE TABLE participante (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE
);

-- Tabela Evento
CREATE TABLE evento (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL,
    data TEXT NOT NULL
);

-- Tabela Inscricao (N:N entre Participante e Evento)
CREATE TABLE inscricao (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    participante_id INTEGER NOT NULL,
    evento_id INTEGER NOT NULL,
    data_inscricao TEXT NOT NULL,
    FOREIGN KEY (participante_id) REFERENCES participante(id) ON DELETE CASCADE,
    FOREIGN KEY (evento_id) REFERENCES evento(id) ON DELETE CASCADE
);

-- Tabela Pagamento (1:1 com Inscricao)
CREATE TABLE pagamento (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    inscricao_id INTEGER NOT NULL UNIQUE,
    valor REAL NOT NULL CHECK (valor >= 0),
    data_pagamento TEXT NOT NULL,
    FOREIGN KEY (inscricao_id) REFERENCES inscricao(id) ON DELETE CASCADE
);

-- Inserção de dados mínimos exigidos
INSERT INTO participante (nome, email) VALUES
('Ana Silva', 'ana.silva@email.com'),
('Bruno Souza', 'bruno.souza@email.com'),
('Carla Pereira', 'carla.pereira@email.com');

INSERT INTO evento (nome, data) VALUES
('Seminário de Tecnologia', '2025-09-15'),
('Workshop de Programação', '2025-10-20');

INSERT INTO inscricao (participante_id, evento_id, data_inscricao) VALUES
(1, 1, '2025-09-01'),
(2, 1, '2025-09-02'),
(2, 2, '2025-09-03'),
(3, 2, '2025-09-04');

INSERT INTO pagamento (inscricao_id, valor, data_pagamento) VALUES
(1, 100.00, '2025-09-05'),
(2, 100.00, '2025-09-06'),
(3, 150.00, '2025-09-07'),
(4, 150.00, '2025-09-08');
