-- Eliminamos el esquema publico 

DROP SCHEMA public;

-- Creamos el esquema para la base de datos 

CREATE  SCHEMA IF NOT EXISTS gimnasio;

-- Creamos el tipo de dato ENUM para la entidad planes

CREATE TYPE gimnasio.duracion_meses AS ENUM (
			'Mensual',
			'Trimestral',
			'Estudiante'
);

-- Creamos el tipo de  dato ENUM para la entidad afiliado

CREATE TYPE gimnasio.estado_inscripcion AS ENUM (
			'Activo',
			'Suspendido',
			'Retirado'
);

-- Creamos la tabla para la entidad independiente plan 

CREATE TABLE IF NOT EXISTS gimnasio.planes(
Id_plan INT UNIQUE NOT NULL primary key,
Nombre_plan VARCHAR (50) NOT NULL,
Precio_mensual DECIMAL (10,2) NOT NULL,
Duracion gimnasio.duracion_meses NOT NULL
);

-- Creamos la tabla para la entidad dependiente Afiliado

CREATE TABLE IF NOT EXISTS gimnasio.afiliados(
Id_afiliado INT UNIQUE NOT NULL primary key,
Nombre_afiliado VARCHAR (60) NOT NULL,
Telefono VARCHAR (10) NOT NULL,
Fecha_incripcion DATE NOT NULL DEFAULT CURRENT_DATE,
Estado gimnasio.estado_inscripcion NOT NULL DEFAULT 'Activo',
Id_plan INT NOT NULL,

CONSTRAINT FK_plan FOREIGN KEY (Id_plan) REFERENCES gimnasio.planes(Id_plan)
);