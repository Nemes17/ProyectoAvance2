-- VAMOS A CREAR LA BASE DE DATOS
CREATE DATABASE IF NOT EXISTS SelloGuardianV2;
USE SelloGuardianV2;

-- CREAMOS LA PRIMERA TABLA INDEPENDIENTE
CREATE TABLE IF NOT EXISTS Usuarios(
Id_usuario INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
Nombre VARCHAR (50),
Correo VARCHAR(70) UNIQUE NOT NULL,
Contraseña VARCHAR(255) NOT NULL,
Fecha_registro DATE,
Rol VARCHAR (60)
);

-- CREAMOS LA PRIMERA TABLA DEPENDIENTE
CREATE TABLE IF NOT EXISTS Administradores(
Id_administrador INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
Nombre VARCHAR (50),
Nivel_acceso VARCHAR(20),
Id_usuario INT NOT NULL,
CONSTRAINT fk_administrador_usuario FOREIGN KEY (Id_usuario) REFERENCES Usuarios (Id_usuario) ON DELETE CASCADE
);

-- CREAMOS LA SEGUNDA TABLA DEPENDIENTE
CREATE TABLE IF NOT EXISTS Fundaciones (
Id_fundacion INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
Logo VARCHAR (255),
Nombre_Organizacion VARCHAR (100),
Descripcion TEXT,
Redes_sociales VARCHAR (255),
Estado_verificacion VARCHAR(30) DEFAULT 'Pendiente',
Documentos_verificacion VARCHAR (255),
Id_usuario INT NOT NULL,

CONSTRAINT fk_fundacion_usuario FOREIGN KEY (Id_usuario) REFERENCES Usuarios (Id_usuario) ON DELETE CASCADE
);

-- CREAMOS LA TERCERA TABLA DEPENDIENTE
CREATE TABLE IF NOT EXISTS UsuariosCivil (
Id_usuarioCivil INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
Documentos_identidad VARCHAR (60) UNIQUE,
Tipo_vivienda VARCHAR (60),
Tiene_mascotas VARCHAR (60),
Ocupacion VARCHAR (60),
Tiempolibre VARCHAR (50),
Id_usuario INT NOT NULL,
CONSTRAINT fk_UsuarioCivil_usuario FOREIGN KEY (Id_usuario) REFERENCES Usuarios (Id_usuario) ON DELETE CASCADE
);

-- CREAMOS LA CUARTA TABLA DEPENDIENTE
CREATE TABLE IF NOT EXISTS Denuncias (
Id_denuncia INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
Descripcion_hecho TEXT NOT NULL,
Ubicacion VARCHAR(255) NOT NULL,
Fecha_denuncia DATETIME DEFAULT CURRENT_TIMESTAMP,
Evidencia_url VARCHAR(255),
Estado_denuncia VARCHAR(20) DEFAULT 'Abierta',
Id_usuario INT NOT NULL,
    
CONSTRAINT fk_denuncia_usuario FOREIGN KEY (Id_usuario) REFERENCES Usuarios (Id_usuario)
);

-- CREAMOS LA QUINTA TABLA INDEPENDIENTE
CREATE TABLE IF NOT EXISTS Mascotas (
Id_mascota INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
Nombre VARCHAR(50) NOT NULL,
Raza VARCHAR(50),
Edad_estimada VARCHAR(30),
Tamaño VARCHAR(20), 
Salud_estado TEXT,
Descripcion_personalidad TEXT,
Foto_url VARCHAR(255),
Estado_adopcion VARCHAR(20) DEFAULT 'Disponible',
Id_fundacion INT NOT NULL,

CONSTRAINT fk_mascota_fundacion FOREIGN KEY (Id_fundacion) REFERENCES Fundaciones (Id_fundacion)
);

-- CREAMOS LA SEXTA TABLA INDEPENDIENTE
CREATE TABLE IF NOT EXISTS Solicitudes_Adopcion (
Id_solicitud INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
Fecha_envio DATETIME DEFAULT CURRENT_TIMESTAMP,
Mensaje_presentacion TEXT,
Estado_solicitud VARCHAR(20) DEFAULT 'Pendiente',
Comentarios_fundacion TEXT,
Id_usuarioCivil INT NOT NULL,
Id_mascota INT NOT NULL,
    
CONSTRAINT fk_solicitud_Usuariocivil FOREIGN KEY (Id_usuarioCivil) REFERENCES UsuariosCivil (Id_usuarioCivil),
CONSTRAINT fk_solicitud_Mascotas FOREIGN KEY (Id_mascota) REFERENCES Mascotas (Id_mascota) 
);