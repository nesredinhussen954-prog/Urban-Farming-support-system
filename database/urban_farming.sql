CREATE DATABASE IF NOT EXISTS urban_farming_db;
USE urban_farming_db;

CREATE TABLE users (
 id INT AUTO_INCREMENT PRIMARY KEY,
 full_name VARCHAR(100) NOT NULL,
 email VARCHAR(120) NOT NULL UNIQUE,
 password_hash CHAR(64) NOT NULL,
 role ENUM('ADMIN','FARMER','AGRONOMIST','MANAGER') NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE plots (
 id INT AUTO_INCREMENT PRIMARY KEY,
 farmer_id INT NOT NULL,
 plot_name VARCHAR(100) NOT NULL,
 location VARCHAR(150),
 area_m2 DECIMAL(10,2) NOT NULL,
 soil_type VARCHAR(80),
 status VARCHAR(30) DEFAULT 'ACTIVE',
 FOREIGN KEY (farmer_id) REFERENCES users(id)
);

CREATE TABLE crops (
 id INT AUTO_INCREMENT PRIMARY KEY,
 plot_id INT NOT NULL,
 crop_name VARCHAR(100) NOT NULL,
 planting_date DATE,
 expected_harvest_date DATE,
 status VARCHAR(30) DEFAULT 'GROWING',
 FOREIGN KEY (plot_id) REFERENCES plots(id)
);

CREATE TABLE equipment (
 id INT AUTO_INCREMENT PRIMARY KEY,
 farmer_id INT NOT NULL,
 equipment_name VARCHAR(100) NOT NULL,
 condition_status VARCHAR(50) DEFAULT 'GOOD',
 quantity INT DEFAULT 1,
 FOREIGN KEY (farmer_id) REFERENCES users(id)
);

CREATE TABLE farm_tasks (
 id INT AUTO_INCREMENT PRIMARY KEY,
 plot_id INT,
 assigned_to INT,
 task_title VARCHAR(150) NOT NULL,
 due_date DATE,
 status VARCHAR(30) DEFAULT 'PENDING',
 FOREIGN KEY (plot_id) REFERENCES plots(id),
 FOREIGN KEY (assigned_to) REFERENCES users(id)
);

CREATE TABLE harvests (
 id INT AUTO_INCREMENT PRIMARY KEY,
 crop_id INT NOT NULL,
 harvest_date DATE NOT NULL,
 quantity_kg DECIMAL(10,2) NOT NULL,
 notes VARCHAR(255),
 FOREIGN KEY (crop_id) REFERENCES crops(id)
);

CREATE TABLE sales (
 id INT AUTO_INCREMENT PRIMARY KEY,
 harvest_id INT NOT NULL,
 sale_date DATE NOT NULL,
 quantity_kg DECIMAL(10,2) NOT NULL,
 unit_price DECIMAL(10,2) NOT NULL,
 buyer VARCHAR(120),
 FOREIGN KEY (harvest_id) REFERENCES harvests(id)
);

CREATE TABLE agronomy_advice (
 id INT AUTO_INCREMENT PRIMARY KEY,
 agronomist_id INT NOT NULL,
 crop_name VARCHAR(100) NOT NULL,
 title VARCHAR(150) NOT NULL,
 advice TEXT NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (agronomist_id) REFERENCES users(id)
);

CREATE TABLE sensor_readings (
 id INT AUTO_INCREMENT PRIMARY KEY,
 plot_id INT NOT NULL,
 device_code VARCHAR(80) NOT NULL,
 temperature_c DECIMAL(6,2),
 soil_moisture DECIMAL(6,2),
 humidity DECIMAL(6,2),
 recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (plot_id) REFERENCES plots(id)
);

-- Demo password for all accounts: farm123
-- SHA-256("farm123")
INSERT INTO users(full_name,email,password_hash,role) VALUES
('System Administrator','admin@farm.local','e15f69372a1000a08c8279e6ec361d1e48979d4daacc098c714cc64030470add','ADMIN'),
('Demo Farmer','farmer@farm.local','e15f69372a1000a08c8279e6ec361d1e48979d4daacc098c714cc64030470add','FARMER'),
('Demo Agronomist','agronomist@farm.local','e15f69372a1000a08c8279e6ec361d1e48979d4daacc098c714cc64030470add','AGRONOMIST'),
('Demo Farm Manager','manager@farm.local','e15f69372a1000a08c8279e6ec361d1e48979d4daacc098c714cc64030470add','MANAGER');
