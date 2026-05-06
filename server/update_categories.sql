-- Actualizar las categorías existentes con los nombres de iconos correctos de FontAwesome
UPDATE categories SET icon = 'money' WHERE name = 'Salario';
UPDATE categories SET icon = 'line-chart' WHERE name = 'Inversiones';
UPDATE categories SET icon = 'cutlery' WHERE name = 'Comida';
UPDATE categories SET icon = 'car' WHERE name = 'Transporte';
UPDATE categories SET icon = 'home' WHERE name = 'Servicios';
UPDATE categories SET icon = 'film' WHERE name = 'Entretenimiento';
UPDATE categories SET icon = 'medkit' WHERE name = 'Salud';
UPDATE categories SET icon = 'graduation-cap' WHERE name = 'Educación';

-- Actualizar las categorías predefinidas
DELETE FROM categories WHERE user_id IS NULL;

DO $$ 
DECLARE
    v_income VARCHAR(10) := 'income'; -- NOSONAR
    v_expense VARCHAR(10) := 'expense'; -- NOSONAR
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