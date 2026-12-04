-- LEGO Star Wars Hub Final Project
-- Creates the database and stores character and collection information

CREATE DATABASE IF NOT EXISTS web_programming;
USE web_programming;

-- Stores registered user accounts
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    username VARCHAR(50),
    password_hash VARCHAR(255)
);

-- Stores Star Wars character information
CREATE TABLE IF NOT EXISTS characters (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    affiliation VARCHAR(100),
    image_url VARCHAR(500)
);

-- Stores different LEGO minifigure variations
CREATE TABLE IF NOT EXISTS minifigures (
    id INT AUTO_INCREMENT PRIMARY KEY,
    character_id INT NOT NULL,
    name VARCHAR(150) NOT NULL,
    figure_number VARCHAR(50) UNIQUE,
    release_year INT,
    image_url VARCHAR(500),
    bricklink_url VARCHAR(500),
    lego_url VARCHAR(500),
    brickset_url VARCHAR(500),
    FOREIGN KEY (character_id)
        REFERENCES characters(id)
        ON DELETE CASCADE
);

-- Stores each registered user's personal collection
CREATE TABLE IF NOT EXISTS collections (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    minifigure_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    `condition` VARCHAR(50) DEFAULT 'Like New',
    notes TEXT,
    date_added TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (user_id, minifigure_id),
    FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,
    FOREIGN KEY (minifigure_id)
        REFERENCES minifigures(id)
        ON DELETE CASCADE
);

-- Adds the initial 20 characters to an empty dictionary
INSERT INTO characters (name, description, affiliation)
SELECT seed.name, seed.description, seed.affiliation
FROM (
    SELECT 'Luke Skywalker' AS name,
    'A Jedi Knight who helped defeat the Galactic Empire.' AS description,
    'Jedi / Rebel Alliance' AS affiliation

    UNION ALL SELECT 'Darth Vader',
    'A powerful Sith Lord formerly known as Anakin Skywalker.',
    'Galactic Empire'

    UNION ALL SELECT 'Ahsoka Tano',
    'A former Jedi Padawan trained by Anakin Skywalker.',
    'Jedi / Republic'

    UNION ALL SELECT 'Obi-Wan Kenobi',
    'A legendary Jedi Master who trained Anakin and Luke Skywalker.',
    'Jedi Order'

    UNION ALL SELECT 'Anakin Skywalker',
    'A powerful Jedi Knight who eventually became Darth Vader.',
    'Galactic Republic'

    UNION ALL SELECT 'Darth Maul',
    'A Sith warrior known for his double-bladed lightsaber.',
    'Sith'

    UNION ALL SELECT 'Yoda',
    'A wise and powerful Grand Master of the Jedi Order.',
    'Jedi Order'

    UNION ALL SELECT 'Han Solo',
    'A smuggler and pilot of the Millennium Falcon.',
    'Rebel Alliance'

    UNION ALL SELECT 'Princess Leia',
    'A leader of the Rebel Alliance and sister of Luke Skywalker.',
    'Rebel Alliance'

    UNION ALL SELECT 'Chewbacca',
    'A loyal Wookiee warrior and companion of Han Solo.',
    'Rebel Alliance'

    UNION ALL SELECT 'Boba Fett',
    'A legendary bounty hunter wearing Mandalorian armor.',
    'Bounty Hunters'

    UNION ALL SELECT 'Captain Rex',
    'A clone captain who served alongside Anakin Skywalker.',
    '501st Legion'

    UNION ALL SELECT 'Commander Cody',
    'A clone commander who served under Obi-Wan Kenobi.',
    '212th Attack Battalion'

    UNION ALL SELECT 'General Grievous',
    'A cyborg general who commanded the Separatist droid army.',
    'Separatists'

    UNION ALL SELECT 'Count Dooku',
    'A former Jedi Master who became a Sith Lord.',
    'Separatists / Sith'

    UNION ALL SELECT 'Emperor Palpatine',
    'A Sith Lord who established the Galactic Empire.',
    'Galactic Empire'

    UNION ALL SELECT 'Din Djarin',
    'A Mandalorian bounty hunter who protects Grogu.',
    'Mandalorians'

    UNION ALL SELECT 'Grogu',
    'A young Force-sensitive child protected by Din Djarin.',
    'Mandalorians'

    UNION ALL SELECT 'R2-D2',
    'An astromech droid who assisted generations of heroes.',
    'Rebel Alliance'

    UNION ALL SELECT 'C-3PO',
    'A protocol droid specializing in communication and translation.',
    'Rebel Alliance'
) AS seed
WHERE NOT EXISTS (
    SELECT 1 FROM characters
    WHERE characters.name = seed.name
);

-- Displays the database tables and character dictionary
SHOW TABLES;
SELECT id, name, affiliation FROM characters;