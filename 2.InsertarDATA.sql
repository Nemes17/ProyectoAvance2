-- VAMOS A INSERTAR LA DATA
USE SelloGuardianV2;

-- INSERTAR 25 USUARIOS
INSERT INTO Usuarios (Nombre, Correo, Contraseña, Fecha_registro, Rol) VALUES  
("David Admin", "admin@sello.com", "pass123", "2024-01-01", "Administrador"),
("Fundación Huellitas", "contacto@huellitas.org", "fund123", "2024-01-02", "Fundacion"),
("Fundación Arca", "info@arca.org", "fund456", "2024-01-03", "Fundacion"),
("Fundación Vida", "vida@animal.com", "fund789", "2024-01-04", "Fundacion"),
("Fundación Peluditos", "peludos@poyan.com", "fund101", "2024-01-05", "Fundacion"),
("Juan Perez", "juan@mail.com", "user1", "2024-01-06", "UsuarioCivil"),
("Maria Lopez", "maria@mail.com", "user2", "2024-01-07", "UsuarioCivil"),
("Pedro Casos", "pedro@mail.com", "user3", "2024-01-08", "UsuarioCivil"),
("Ana Ruiz", "ana@mail.com", "user4", "2024-01-09", "UsuarioCivil"),
("Luis Diaz", "luis@mail.com", "user5", "2024-01-10", "UsuarioCivil"),
("Elena Gomez", "elena@mail.com", "user6", "2024-01-11", "UsuarioCivil"),
("Diego Torres", "diego@mail.com", "user7", "2024-01-12", "UsuarioCivil"),
("Sofia Mora", "sofia@mail.com", "user8", "2024-01-13", "UsuarioCivil"),
("Javier Rios", "javier@mail.com", "user9", "2024-01-14", "UsuarioCivil"),
("Lucia Fernandez", "lucia@mail.com", "user10", "2024-01-15", "UsuarioCivil"),
("Ricardo Paz", "ricardo@mail.com", "user11", "2024-01-16", "UsuarioCivil"),
("Camila Ortega", "camila@mail.com", "user12", "2024-01-17", "UsuarioCivil"),
("Andres Prado", "andres@mail.com", "user13", "2024-01-18", "UsuarioCivil"),
("Paola Sanchez", "paola@mail.com", "user14", "2024-01-19", "UsuarioCivil"),
("Mario Velasco", "mario@mail.com", "user15", "2024-01-20", "UsuarioCivil"),
("Jimena Castro", "jimena@mail.com", "user16", "2024-01-21", "UsuarioCivil"),
("Hugo Meneses", "hugo@mail.com", "user17", "2024-01-22", "UsuarioCivil"),
("Natalia Erazo", "natalia@mail.com", "user18", "2024-01-23", "UsuarioCivil"),
("Oscar Bolaños", "oscar@mail.com", "user19", "2024-01-24", "UsuarioCivil"),
("Gloria Vivas", "gloria@mail.com", "user20", "2024-01-25", "UsuarioCivil");

-- INSERTAR PERFILES ESPECÍFICOS
INSERT INTO Administradores (Nombre, Nivel_acceso, Id_usuario) VALUES ("David Admin", "SuperAdmin", 1);

INSERT INTO Fundaciones (Nombre_Organizacion, Id_usuario) VALUES 
("Huellitas Popayán", 2), ("Arca del Cauca", 3), ("Vida Animal", 4), ("Peluditos con Amor", 5);

INSERT INTO UsuariosCivil (Id_usuario, Documentos_identidad, Ocupacion, Tipo_vivienda) VALUES 
(6, "111", "Ingeniero", "Casa"), (7, "222", "Enfermera", "Apartamento"), 
(8, "333", "Estudiante", "Casa"), (9, "444", "Contadora", "Casa"), 
(10, "555", "Chef", "Apartamento"), (11, "666", "Abogado", "Casa"), 
(12, "777", "Mecánico", "Finca"), (13, "888", "Diseñadora", "Apartamento"), 
(14, "999", "Conductor", "Casa"), (15, "000", "Docente", "Casa"),
(16, "121", "Arquitecto", "Apartamento"), (17, "232", "Psicóloga", "Casa"), 
(18, "343", "Vendedor", "Casa"), (19, "454", "Analista", "Apartamento"), 
(20, "565", "Barista", "Casa"), (21, "676", "Dentista", "Apartamento"), 
(22, "787", "Policía", "Casa"), (23, "898", "Secretaria", "Casa"), 
(24, "909", "Programador", "Finca"), (25, "010", "Artista", "Apartamento");

INSERT INTO Mascotas (Nombre, Raza, Edad_estimada, Tamaño, Estado_adopcion, Id_fundacion) VALUES 
("Firulais", "Criollo", "2 años", "Mediano", "Disponible", 1),
("Luna", "Labrador", "5 meses", "Grande", "Disponible", 1),
("Rocky", "Pitbull", "3 años", "Grande", "Adoptado", 2),
("Bella", "Poodle", "1 año", "Pequeño", "Disponible", 3),
("Toby", "Golden", "4 años", "Grande", "Disponible", 4),
("Apolo", "Pastor Alemán", "2 años", "Grande", "Disponible", 2),
("Nala", "Gato Persa", "3 años", "Pequeño", "Disponible", 3);

INSERT INTO Denuncias (Descripcion_hecho, Ubicacion, Id_usuario) VALUES 
("Perro en estado de abandono en el parque", "Barrio Centro", 6),
("Maltrato animal en una vivienda", "Barrio Norte", 7),
("Gato atrapado en un árbol hace dos días", "Calle 5", 8),
("Perrito herido por atropellamiento", "Avenida Panamericana", 9),
("Venta ilegal de aves silvestres", "Plaza de mercado", 10);

INSERT INTO Solicitudes_Adopcion (Mensaje_presentacion, Estado_solicitud, Id_usuarioCivil, Id_mascota) VALUES 
("Hola, tengo espacio y mucho amor para Luna", "Pendiente", 1, 2),
("Quiero adoptar a Firulais para que cuide mi finca", "Aprobado", 2, 1),
("Me interesa mucho Bella, ya tuve perros antes", "Pendiente", 3, 4),
("Busco un compañero como Toby", "Rechazado", 4, 5);