create database recipes;
use recipes;

-- Create a table to store recipes
CREATE TABLE recipes (
    recipe_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    instructions TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create a table to store ingredients
CREATE TABLE ingredients (
    ingredient_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    category VARCHAR(100)
);

-- Create a table to associate recipes with ingredients
CREATE TABLE recipe_ingredients (
    recipe_id INT,
    ingredient_id INT,
    amount VARCHAR(50),
    FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id),
    FOREIGN KEY (ingredient_id) REFERENCES ingredients(ingredient_id)
);

-- Insert some sample ingredients
INSERT INTO ingredients (name, category) VALUES
('Tomato', 'Vegetable'),
('Onion', 'Vegetable'),
('Chicken Breast', 'Meat'),
('Olive Oil', 'Condiment');

-- Insert some sample recipes
INSERT INTO recipes (title, description, instructions) VALUES
('Chicken Pasta', 'Delicious pasta with chicken and tomato sauce', '1. Boil pasta in salted water. 2. Cook chicken in olive oil. 3. Add tomatoes and onions. 4. Combine with pasta.'),
('Vegetable Salad', 'Healthy salad with fresh vegetables', '1. Chop vegetables. 2. Mix in a bowl. 3. Add dressing. 4. Toss well.');

-- Associate ingredients with recipes
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount) VALUES
(1, 1, '2'),
(1, 2, '1'),
(1, 3, '300g'),
(1, 4, '2tbsp'),
(2, 1, '1'),
(2, 2, '1'),
(2, 4, '2tbsp');
