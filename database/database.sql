-- ========================
-- Base de datos 
-- ========================

-- Usar datos de hospital 
CREATE DATABASE IF NOT EXISTS hospitaldb;
USE hospitaldb;

GRANT SELECT ON  hospitaldb.* TO 'SUPERVISOR'@'%';
FLUSH PRIVILEGES;


CREATE TABLE especialidades (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL
);

INSERT INTO especialidades (nombre) VALUES
('Cardiología'),
('Neurología'),
('Pediatría'),
('Oncología'),
('Traumatología');

-- =========================
-- DOCTORES
-- =========================
CREATE TABLE doctores (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100),
  apellido VARCHAR(100),
  especialidad_id INT,
  FOREIGN KEY (especialidad_id) REFERENCES especialidades(id)
);

INSERT INTO doctores (nombre, apellido, especialidad_id) VALUES
('Juan','Pérez',1),
('María','López',2),
('Carlos','Ramírez',3),
('Ana','Torres',4),
('Luis','Gómez',5),
('Elena','Salas',1),
('Pedro','Vargas',2);

-- =========================
-- PACIENTES
-- =========================
CREATE TABLE pacientes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100),
  apellido VARCHAR(100),
  sexo ENUM('M','F'),
  fecha_nacimiento DATE
);

INSERT INTO pacientes (nombre, apellido, sexo, fecha_nacimiento) VALUES
('José','Quispe','M','1990-05-10'),
('Lucía','Rojas','F','1985-08-22'),
('Miguel','Huamán','M','2000-01-15'),
('Sofía','Mendoza','F','1997-11-03'),
('Andrés','Castillo','M','1978-06-18'),
('Paola','Vega','F','1992-03-25'),
('Daniel','Flores','M','1988-09-12'),
('Rosa','Cruz','F','1969-12-01'),
('Javier','Ortega','M','2002-07-07'),
('Claudia','Pineda','F','1995-10-30');

-- =========================
-- ENFERMEDADES
-- =========================
CREATE TABLE enfermedades (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(150),
  tipo VARCHAR(100)
);

INSERT INTO enfermedades (nombre, tipo) VALUES
('Hipertensión','Crónica'),
('Diabetes','Crónica'),
('COVID-19','Infecciosa'),
('Anemia','Hematológica'),
('Asma','Respiratoria'),
('Migraña','Neurológica'),
('Cáncer','Oncológica');

-- =========================
-- CONSULTAS
-- =========================
CREATE TABLE consultas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  paciente_id INT,
  doctor_id INT,
  fecha DATE,
  FOREIGN KEY (paciente_id) REFERENCES pacientes(id),
  FOREIGN KEY (doctor_id) REFERENCES doctores(id)
);

INSERT INTO consultas (paciente_id, doctor_id, fecha) VALUES
(1,1,'2024-01-10'),
(2,2,'2024-01-12'),
(3,3,'2024-01-15'),
(4,4,'2024-01-18'),
(5,5,'2024-01-20'),
(6,6,'2024-01-22'),
(7,7,'2024-01-25'),
(8,1,'2024-01-27'),
(9,2,'2024-01-29'),
(10,3,'2024-02-01');

-- =========================
-- EXAMENES
-- =========================
CREATE TABLE examenes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(150)
);

INSERT INTO examenes (nombre) VALUES
('Análisis de Sangre'),
('Rayos X'),
('Resonancia Magnética'),
('Electrocardiograma'),
('Prueba de Glucosa');

-- =========================
-- RESULTADOS DE EXAMEN
-- =========================
CREATE TABLE resultados_examen (
  id INT AUTO_INCREMENT PRIMARY KEY,
  consulta_id INT,
  examen_id INT,
  resultado VARCHAR(200),
  FOREIGN KEY (consulta_id) REFERENCES consultas(id),
  FOREIGN KEY (examen_id) REFERENCES examenes(id)
);

INSERT INTO resultados_examen (consulta_id, examen_id, resultado) VALUES
(1,1,'Normal'),
(2,5,'Glucosa elevada'),
(3,2,'Sin anomalías'),
(4,3,'Hallazgos leves'),
(5,4,'Ritmo irregular'),
(6,1,'Anemia leve'),
(7,2,'Fractura detectada'),
(8,5,'Normal'),
(9,3,'Migraña'),
(10,4,'Normal');

-- =========================
-- HOSPITALIZACIONES
-- =========================
CREATE TABLE hospitalizaciones (
  id INT AUTO_INCREMENT PRIMARY KEY,
  paciente_id INT,
  enfermedad_id INT,
  fecha_ingreso DATE,
  fecha_alta DATE,
  FOREIGN KEY (paciente_id) REFERENCES pacientes(id),
  FOREIGN KEY (enfermedad_id) REFERENCES enfermedades(id)
);

INSERT INTO hospitalizaciones (paciente_id, enfermedad_id, fecha_ingreso, fecha_alta) VALUES
(1,1,'2024-01-05','2024-01-12'),
(2,2,'2024-01-10','2024-01-18'),
(4,3,'2024-01-15','2024-01-25'),
(6,4,'2024-01-20','2024-01-30'),
(8,5,'2024-02-01','2024-02-10');
