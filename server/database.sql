-- create the database
CREATE DATABASE walletsave;

-- create a table for users
CREATE TABLE users
(
    user_id SERIAL PRIMARY KEY,
    firstname VARCHAR2(50) NOT NULL,
    lastname VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) NOT NULL UNIQUE,
    phone BIGINT NOT NULL,
    password VARCHAR2(200) NOT NULL
);

-- create a table for categories
CREATE TABLE categories
(
    category_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    name VARCHAR2(50) NOT NULL,
    type VARCHAR2(10) NOT NULL CHECK (type IN ('income', 'expense')), -- NOSONAR
    icon VARCHAR2(50),
    color VARCHAR2(7),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, name, type)
);

-- create a table for transactions
CREATE TABLE transactions
(
    transaction_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    category_id INTEGER REFERENCES categories(category_id),
    amount DECIMAL(12,2) NOT NULL,
    type VARCHAR2(10) NOT NULL CHECK (type IN ('income', 'expense')), -- NOSONAR
    description TEXT,
    date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- create default categories
DO $$ 
DECLARE
    v_income VARCHAR2(10) := 'income'; -- NOSONAR
    v_expense VARCHAR2(10) := 'expense'; -- NOSONAR
BEGIN
    INSERT INTO categories (name, type, icon, color) VALUES
    ('Salario', v_income, 'money', '#4CAF50'),
    ('Inversiones', v_income, 'line-chart', '#2196F3'),
    ('Comida', v_expense, 'cutlery', '#FF5722'),
    ('Transporte', v_expense, 'car', '#795548'),
    ('Servicios', v_expense, 'home', '#607D8B'),
    ('Entretenimiento', v_expense, 'film', '#9C27B0'),
    ('Salud', v_expense, 'medkit', '#F44336'),
    ('Educación', v_expense, 'graduation-cap', '#FF9800');
END $$;