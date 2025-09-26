DROP TABLE IF EXISTS Receta_Medicamento;
DROP TABLE IF EXISTS Receta;
DROP TABLE IF EXISTS Cita;
DROP TABLE IF EXISTS Paciente;
DROP TABLE IF EXISTS Medico;


CREATE DATABASE IF NOT EXISTS consultorio_salud_total;
USE consultorio_salud_total;


CREATE TABLE Medico (
    nro_colegiado INT PRIMARY KEY,  
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(80),
    horario VARCHAR(100)
);


CREATE TABLE Paciente (
    dni VARCHAR(20) PRIMARY KEY,            
    nombre VARCHAR(120) NOT NULL,
    fecha_nacimiento DATE,
    genero ENUM('Masculino','Femenino','Otro'),
    direccion VARCHAR(200),
    telefono VARCHAR(30),
    correo VARCHAR(100)
);


CREATE TABLE Cita (
    id_cita INT AUTO_INCREMENT PRIMARY KEY,
    fecha_hora DATETIME NOT NULL,
    motivo TEXT,
    tipo_consulta ENUM('Primera','Seguimiento'),
    dni VARCHAR(20) NOT NULL,               
    nro_colegiado INT NOT NULL,     
    FOREIGN KEY (dni) REFERENCES Paciente(dni),
    FOREIGN KEY (nro_colegiado) REFERENCES Medico(nro_colegiado)
);


CREATE TABLE Receta (
    id_receta INT AUTO_INCREMENT PRIMARY KEY,
    id_cita INT UNIQUE,                     
    FOREIGN KEY (id_cita) REFERENCES Cita(id_cita) ON DELETE CASCADE
);


CREATE TABLE Receta_Medicamento (
    id_medicamento INT AUTO_INCREMENT PRIMARY KEY,
    id_receta INT NOT NULL,                 
    nombre VARCHAR(50) NOT NULL,
    dosis VARCHAR(100) NOT NULL,
    duracion VARCHAR(100) NOT NULL,
    FOREIGN KEY (id_receta) REFERENCES Receta(id_receta) ON DELETE CASCADE
    );
