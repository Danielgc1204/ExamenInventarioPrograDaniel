
create database InventarioUH
go

use InventarioUH
go

/** Tablas **/

create table Bodega 
(
  id int primary key identity (1,1),
  nombre varchar(30) not null, --obligatorio , 
  ubicacion varchar(50) null,
)

create table TipoArticulo
(
 id int primary key identity(100, 10), --100 110 120 130
 descripcion varchar (30) not null, -- campo obligatorio
)

--tablas: Articulos: codigo, descripcion, precio, tipoArticulo, cantidad, bodega1

create table Articulo
(
 id int primary key identity (1000,100), -- 1000 1100 1200 1300
 descripcion varchar(50) not null,
 precio decimal (10,4) default 0,
 cantidad int not null default 0, 
 idbodega int, -- llave foranea de la tabla bodega
 idtipo int, -- llave foranea de la tabla bodega
 CONSTRAINT FK_idbodega FOREIGN KEY (idbodega) REFERENCES Bodega(id),
 CONSTRAINT FK_idtipoArticulo FOREIGN KEY (idtipo) REFERENCES TipoArticulo(id),
)

-- CRUD insert, delete, update, select

-- insert
insert into bodega values ('Bodega 1','Almacen 1')
insert into bodega values ('Bodega 2', 'Almacen 2')
insert into bodega values ('Bodega 3', 'Almacen 3')

--select Consultar

select * from bodega
select id, nombre, ubicacion from bodega where id = 3

-- update Actualizar

Declare @valor varchar(50)

SET @valor = 'Almacen' 
update Bodega set Ubicacion= @valor, nombre = 'xyz' where id = 2

-- Delete borrar

delete Bodega where id = 1