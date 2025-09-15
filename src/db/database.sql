create database control_usuarios;
use control_usuarios;

create table roles (
    id_rol int auto_increment primary key,
    nombre varchar(50)
);

create table permisos (
    id_permiso int auto_increment primary key,
    nombre varchar(50),
    descripcion TEXT
);

create table rol_permiso (
    id_rol_permiso int auto_increment primary key,
    id_rol int,
    permiso_id int,
    foreign key (id_rol) references roles(id_rol),
    foreign key (permiso_id) references permisos(id_permiso)
);

create table usuarios (
    id_usuario int auto_increment primary key,
    nombre varchar(100),
    email varchar(300),
    clave varchar(500),
    id_rol int,
    foreign key (id_rol) references roles(id_rol)
);

--Insert roles
insert into roles (nombre) values
('Administrador'),
('Empleados');

-- Insert permisos
Insert into permisos (nombre, descripcion) values
('Crear', 'Permite crear nuevos registros'),
('Leer', 'Permite visualizar registros'),
('Actualizar', 'Permite modificar registros existentes'),
('Eliminar', 'Permite eliminar registros');

-- Asignar permisos al rol Administrador (id_rol = 1)
insert into rol_permiso (id_rol, permiso_id) values
(1, 1), -- Crear
(1, 2), -- Leer
(1, 3), -- Actualizar
(1, 4); -- Eliminar

-- Asignar permisos al rol Empleados (id_rol = 2), solo Leer
insert into rol_permiso (id_rol, permiso_id) values
(2, 2); -- Leer

-- Insertar usuario Admin (contraseña: 123456)
insert into usuarios (nombre, email, clave, id_rol) values
('Admin','admin@gmail.com', '$2b$10$wLyuMd5mP.D5YekcUa2uSOQIRXvXFyKmpz3go/ryHgHu1ihTtioa6', 1);
-- La contraseña es 1

insert into usuarios (nombre, email, clave, id_rol) values
('Empleado','empleado@gmail.com', '$2b$10$wLyuMd5mP.D5YekcUa2uSOQIRXvXFyKmpz3go/ryHgHu1ihTtioa6', 2);
-- La contraseña es 1