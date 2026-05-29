
-- CREAR TABLAS

create table libros(
	codigo varchar(5) primary key,
	titulo varchar(50) not null,
	paginas int not null
);


create table autores(
	id int primary key,
	nombre varchar(50) not null,
	pais varchar(30) not null
);

-- TABLA DE ROMPIMIENTO

create table libro_autor(
	la_libro_codigo_fk varchar(5) not null,
	la_autor_id_fk int not null,
	anio_publicacion int not null,

	constraint libro_fk foreign key(la_libro_codigo_fk)
	references libros(codigo),

	constraint autor_fk foreign key(la_autor_id_fk)
	references autores(id),

	constraint libro_autor_pk
	primary key(la_libro_codigo_fk, la_autor_id_fk)
);

-- INSERTAR DATOS EN LIBROS

insert into libros(codigo, titulo, paginas)
values
('L1','Clean Code',450),
('L2','Java Basico',320),
('L3','Python Total',280),
('L4','SQL para Todos',390);

-- INSERTAR DATOS EN AUTORES

insert into autores(id, nombre, pais)
values
(1,'Robert Martin','Estados Unidos'),
(2,'Juan Perez','Ecuador'),
(3,'Ana Lopez','Colombia');

-- INSERTAR DATOS EN LIBRO_AUTOR

insert into libro_autor(
	la_libro_codigo_fk,
	la_autor_id_fk,
	anio_publicacion
)
values
('L1',1,2019),
('L2',2,2021),
('L3',2,2023),
('L4',3,2022),
('L1',3,2020);


-- CONSULTA 1

select l.titulo,
	   a.nombre,
	   a.pais,
	   la.anio_publicacion
from libro_autor la
inner join libros l
on la.la_libro_codigo_fk = l.codigo
inner join autores a
on la.la_autor_id_fk = a.id;

-- CONSULTA 2

select l.titulo,
	   la.anio_publicacion
from libro_autor la
inner join libros l
on la.la_libro_codigo_fk = l.codigo
where la.anio_publicacion > 2020;


-- CONSULTA 3

select *
from autores
where pais = 'Ecuador';


-- CONSULTA 4

select l.titulo,
	   a.nombre,
	   la.anio_publicacion
from libro_autor la
inner join libros l
on la.la_libro_codigo_fk = l.codigo
inner join autores a
on la.la_autor_id_fk = a.id
order by la.anio_publicacion desc;


-- CONSULTA 5

select a.nombre,
	   count(*) as cantidad_libros
from libro_autor la
inner join autores a
on la.la_autor_id_fk = a.id
group by a.nombre;


-- ALTER TABLE
-- AGREGAR PRECIO

alter table libros
add column precio double precision;


-- ACTUALIZAR PRECIOS

update libros
set precio = 25.50
where codigo = 'L1';


update libros
set precio = 18.75
where codigo = 'L2';


update libros
set precio = 30.00
where codigo = 'L3';


-- CREAR BASE DE DATOS


create database biblioteca_db;


-- CREAR TABLAS


create table libros(
	codigo varchar(5) primary key,
	titulo varchar(50) not null,
	paginas int not null
);


create table autores(
	id int primary key,
	nombre varchar(50) not null,
	pais varchar(30) not null
);


-- TABLA DE ROMPIMIENTO

create table libro_autor(
	la_libro_codigo_fk varchar(5) not null,
	la_autor_id_fk int not null,
	anio_publicacion int not null,

	constraint libro_fk foreign key(la_libro_codigo_fk)
	references libros(codigo),

	constraint autor_fk foreign key(la_autor_id_fk)
	references autores(id),

	constraint libro_autor_pk
	primary key(la_libro_codigo_fk, la_autor_id_fk)
);


-- INSERTAR DATOS EN LIBROS

insert into libros(codigo, titulo, paginas)
values
('L1','Clean Code',450),
('L2','Java Basico',320),
('L3','Python Total',280),
('L4','SQL para Todos',390);


-- INSERTAR DATOS EN AUTORES

insert into autores(id, nombre, pais)
values
(1,'Robert Martin','Estados Unidos'),
(2,'Juan Perez','Ecuador'),
(3,'Ana Lopez','Colombia');


-- INSERTAR DATOS EN LIBRO_AUTOR

insert into libro_autor(
	la_libro_codigo_fk,
	la_autor_id_fk,
	anio_publicacion
)
values
('L1',1,2019),
('L2',2,2021),
('L3',2,2023),
('L4',3,2022),
('L1',3,2020);


-- CONSULTA 1

select l.titulo,
	   a.nombre,
	   a.pais,
	   la.anio_publicacion
from libro_autor la
inner join libros l
on la.la_libro_codigo_fk = l.codigo
inner join autores a
on la.la_autor_id_fk = a.id;

-- CONSULTA 2

select l.titulo,
	   la.anio_publicacion
from libro_autor la
inner join libros l
on la.la_libro_codigo_fk = l.codigo
where la.anio_publicacion > 2020;


-- CONSULTA 3

select *
from autores
where pais = 'Ecuador';


-- CONSULTA 4

select l.titulo,
	   a.nombre,
	   la.anio_publicacion
from libro_autor la
inner join libros l
on la.la_libro_codigo_fk = l.codigo
inner join autores a
on la.la_autor_id_fk = a.id
order by la.anio_publicacion desc;


-- CONSULTA 5

select a.nombre,
	   count(*) as cantidad_libros
from libro_autor la
inner join autores a
on la.la_autor_id_fk = a.id
group by a.nombre;


-- ALTER TABLE
-- AGREGAR PRECIO

alter table libros
add column precio double precision;


-- ACTUALIZAR PRECIOS

update libros
set precio = 25.50
where codigo = 'L1';


update libros
set precio = 18.75
where codigo = 'L2';


update libros
set precio = 99.0
where codigo = 'L4';


-- MOSTRAR TITULO Y PRECIO

select titulo, precio
from libros;

-- MOSTRAR TITULO Y PRECIO

select titulo, precio
from libros;