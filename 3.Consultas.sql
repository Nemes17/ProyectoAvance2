-- VAMOS HACER LAS CONSULTAS SENCILLAS
-- VER TODAS LAS MASCOTAS
SELECT * FROM Mascotas;

-- VER NOMBRE Y CORREO DE LOS USUARIOS
SELECT Nombre, Correo FROM Usuarios;

-- VER DENUNCIAS QUE SIGUEN ABIERTAS
SELECT * FROM Denuncias WHERE Estado_denuncia = "Abierta";

-- VER MASCOTAS DISPONIBLES CON SU RAZA Y TAMAÑO
SELECT Nombre, Raza, Tamaño FROM Mascotas WHERE Estado_adopcion = "Disponible";


-- VAMOS HACER LAS CONSULTAS CON JOIN
-- VER QUE MASCOTA TIENE CADA FUNDACION
SELECT Fundaciones.Nombre_Organizacion, Mascotas.Nombre 
FROM Fundaciones 
JOIN Mascotas ON Fundaciones.Id_fundacion = Mascotas.Id_fundacion;

--  VER QUIEN PUSO UNA DENUNCIA Y QUE REPORTO
SELECT Usuarios.Nombre, Denuncias.Descripcion_hecho 
FROM Usuarios 
JOIN Denuncias ON Usuarios.Id_usuario = Denuncias.Id_usuario;

--  VER EL ESTADO DE LAS SOLICITUDES DE ADOPCION (UNE 3 TABLAS)
SELECT UsuariosCivil.Id_usuarioCivil, Mascotas.Nombre, Solicitudes_Adopcion.Estado_solicitud
FROM Solicitudes_Adopcion
JOIN UsuariosCivil ON Solicitudes_Adopcion.Id_usuarioCivil = UsuariosCivil.Id_usuarioCivil
JOIN Mascotas ON Solicitudes_Adopcion.Id_mascota = Mascotas.Id_mascota;

-- VER LOS DATOS DE LAS FUNDACIONES Y EL USUARIO QUE LAS MANEJA
SELECT Usuarios.Nombre, Fundaciones.Nombre_Organizacion, Fundaciones.Estado_verificacion
FROM Usuarios 
JOIN Fundaciones ON Usuarios.Id_usuario = Fundaciones.Id_usuario;


