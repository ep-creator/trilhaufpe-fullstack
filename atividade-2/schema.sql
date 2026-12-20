-- Atividade 2 · Parte 1: crie as três tabelas.
--
-- Escreva aqui um CREATE TABLE para cada tabela: events, users e registrations.
-- Os nomes de tabela e de coluna precisam bater com os do dados.sql.
-- Leia o atividade-2/README.md para ver as regras que cada tabela precisa garantir.

CREATE TABLE events (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    date TEXT NOT NULL,
    capacity INTEGER CHECK(capacity>0) NOT NULL
);

CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    email TEXT NOT NULL,
    name TEXT NOT NULL
);

CREATE TABLE registrations (
    id INTEGER PRIMARY KEY, 
    event_id INTEGER NOT NULL REFERENCES events(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    UNIQUE (event_id, user_id)
);

