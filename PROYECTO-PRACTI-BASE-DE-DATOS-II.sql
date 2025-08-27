
# TABLA DE USUARIOS 

create table Usuarios (
    id_usuario int auto_increment primary key,
    nombre varchar(255) not null,
    tipo_usuario enum("Estudiante", "Docente", "Admin") not null,
    correo varchar(255) unique not null
);

# INSERTAR DATOS TABLA USUARIOS 

insert into Usuarios (nombre, tipo_usuario, correo) values
("Jonh Edwin", "Estudiante", "jonh.@gmail.com"),
("Leidy Moncayo", "Docente", "monca.@gmail.com"),
("María Muñoz", "Estudiante", "maria.perez@gmail.com"),
("Liliana Dias", "Admin", "lili.dias@gmail.com"),
("Gustavo nanes", "Estudiante", "gus.nanes@gmail.com"),
("Carlos Realpe", "Admin", "carlos.@gmail.com");

# MOSTRAR ESTRUCTURA DE LA TABLA 

DESCRIBE Usuarios;

# MOSTRAR TABLA CON DATOS INSERTADOS 
 
 SELECT * FROM Usuarios;

--------------------------------------------------------------------------------------------------------------- 
 
 #CREAR TABLA DE LABORATORIOS 
 
create table Laboratorios (
    id_laboratorio int auto_increment primary key,
    nombre varchar(255) not null,
    ubicacion varchar(255),
    capacidad int
);

# INSERTAR DATOS EN LA TABLA DE LABORATORIOS

insert into Laboratorios (nombre, ubicacion, capacidad) values
("Lab A", "Edificio 1 - Piso 2", 30),
("Lab B", "Edificio 1 - Piso 3", 25),
("Lab C", "Edificio 3 - Piso 1", 35),
("Lab D", "Edificio 2 - Piso 1", 20);

# MOSTRAR ESTRUCTURA DE LA TABLA

DESCRIBE Laboratorios;

# MOSTRAR TABLA CON DATOS INSERTADOS 

SELECT * FROM Laboratorios;


---------------------------------------------------------------------------------------------------------------------------------
	# CREAR TABLA DE EQUIPOS 
    
    create table Equipos (
		id_equipo int auto_increment primary key,
		id_laboratorio int,
		codigo_inventario varchar(255) unique not null,
		estado enum("Disponible", "Ocupado", "Mantenimiento") default "Disponible",
		foreign key (id_laboratorio) references Laboratorios(id_laboratorio)
	);

# INSERTAR DATOS EN LA TABLA DE EQUIPOS

insert into Equipos (id_laboratorio, codigo_inventario, estado) values
(1, "PC-A01", "disponible"),
(4, "PC-A02", "disponible"),
(1, "PC-A03", "disponible"),
(2, "PC-B01", "disponible"),
(2, "PC-B02", "disponible"),
(3, "PC-C01", "disponible");

 # MOSTRAR ESTRUCTURA DE LA TABLA

DESCRIBE Equipos;

# MOSTRAR TABLA CON DATOS INSERTADOS 

SELECT * FROM Equipos;
----------------------------------------------------------------------------------------------------------------------------------
	# CREAR TABLA DE RESERVAS
    
create table Reservas (
    id_reserva int auto_increment primary key,
    id_usuario int,
    id_equipo int,
    fecha_reserva date not null,
    hora_inicio time not null,
    hora_fin time not null,
    foreign key (id_usuario) references Usuarios(id_usuario),
    foreign key (id_equipo) references Equipos(id_equipo)
);

# INSERTAR DATOS EN LA TABLA DE RESERVAS

insert into Reservas (id_usuario, id_equipo, fecha_reserva, hora_inicio, hora_fin) values
(1, 1, "2025-08-26", "08:00:00", "10:00:00"),
(2, 4, "2025-08-26", "09:00:00", "11:00:00"),
(4, 3, "2025-08-26", "09:00:00", "11:00:00"),
(3, 2, "2025-08-27", "14:00:00", "16:00:00");

 # MOSTRAR ESTRUCTURA DE LA TABLA

DESCRIBE Reservas;

# MOSTRAR TABLA CON DATOS INSERTADOS 

SELECT * FROM Reservas;
-------------------------------------------------------------------------------------------------------------------------------------
# AL INSERTAR RESERVA EL ESTADO PASA A OCUPAR EQUIPO

create trigger ocupar_equipo
after insert on Reservas
for each row
update Equipos
set estado = "ocupado"
where id_equipo = new.id_equipo;

insert into Reservas (id_usuario, id_equipo, fecha_reserva, hora_inicio, hora_fin)
values (1, 1, "2025-08-26", "08:00:00", "10:00:00");

insert into Reservas (id_usuario, id_equipo, fecha_reserva, hora_inicio, hora_fin)
values (4, 3, "2025-08-26", "10:00:00", "11:00:00");


----------------------------------------------------------------------------------------------------------------------------------
# LIBERAR EQUIPO CUANDO TERMINE LA RESERVA 


delete from Reservas
where id_reserva = 2;

-------------------------------------------------------------------------------------------------------------------------------------

# CONSULTAR RESERVAS REALIZADAS 

select Reservas.id_reserva, 
       usuarios.nombre as usuario, 
       Equipos.codigo_inventario as equipo, 
       laboratorios.nombre as laboratorio,
       Reservas.fecha_reserva, Reservas.hora_inicio, Reservas.hora_fin
FROM Reservas Reservas
JOIN Usuarios Usuarios ON Reservas.id_usuario = Usuarios.id_usuario
JOIN Equipos Equipos ON Reservas.id_equipo = Equipos.id_equipo
JOIN Laboratorios laboratorios ON Equipos.id_laboratorio = laboratorios.id_laboratorio
ORDER BY Reservas.fecha_reserva, Reservas.hora_inicio;


------------------------------------------------------------------------------------------------------------------------

# PERSONA QUIEN USO EL EQUIPO Y NOMBRE DE LA PERSONA 

select usuarios.nombre, Reservas.fecha_reserva, Reservas.hora_inicio, Reservas.hora_fin
FROM Reservas Reservas
JOIN Usuarios usuarios ON Reservas.id_usuario = usuarios.id_usuario
WHERE Reservas.id_equipo = 1;
