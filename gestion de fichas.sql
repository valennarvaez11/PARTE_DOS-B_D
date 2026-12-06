-- Borramos el esquema publico

DROP SCHEMA public;

-- Creamos el esquema para la base de datos

CREATE SCHEMA IF NOT EXISTS gestion_fichas;

-- Creamos el tipo de dato ENUM para la entidad programa

CREATE TYPE gestion_fichas.nivel_programa AS ENUM (
			'Tecnico',
			'Tecnologo',
			'Especializacion'
);

-- Creamos el tipo de dato ENUM para la entidad instructores

CREATE TYPE gestion_fichas.tiempo_jornada AS ENUM (
			'Mañana',
			'Tarde',
			'Noche',
			'Mixta'
);

-- Creamos la tabla para la entidad independiente programas

CREATE TABLE IF NOT EXISTS gestion_fichas.programas(
Id_programa INT UNIQUE NOT NULL primary key,
Nombre_programa VARCHAR (50) NOT NULL,
Nivel gestion_fichas.nivel_programa NOT NULL,
Duracion_meses INT NOT NULL
);

-- Creamos la tabla para la entidad independiente instructor

CREATE TABLE IF NOT EXISTS gestion_fichas.instructores(
Id_instructor INT UNIQUE NOT NULL primary key,
Horas_asignadas TIME NOT NULL
);

-- Creamos la tabla para la entidad dependiente ficha

CREATE TABLE IF NOT EXISTS gestion_fichas.fichas(
Id_ficha INT UNIQUE NOT NULL primary key,
Jornada gestion_fichas.tiempo_jornada NOT NULL,
Fecha_inicio DATE NOT NULL,
Fecha_fin DATE NOT NULL,
Id_programa INT NOT NULL,

CONSTRAINT FK_programa FOREIGN KEY (Id_programa) REFERENCES gestion_fichas.programas(Id_programa)
);

-- Creamos la tabla para la entiidad dependiente aprendiz

CREATE TABLE IF NOT EXISTS gestion_fichas.aprendices(
Id_aprendiz INT UNIQUE NOT NULL primary key,
Nombre_aprendiz VARCHAR (60) NOT NULL,
Correo VARCHAR (30) NOT NULL,
Telefono VARCHAR (10) NOT NULL,
Id_ficha INT NOT NULL,

CONSTRAINT FK_ficha FOREIGN KEY (Id_ficha) REFERENCES gestion_fichas.fichas(Id_ficha)
);

-- Creamos la tabla para la entidad dependiente multiple competencia

CREATE TABLE IF NOT EXISTS gestion_fichas.competencias(
Id_competencia INT UNIQUE NOT NULL primary key,
Nombre_competencia VARCHAR (50) NOT NULL,
Horas_competencia TIME NOT NULL,
Id_ficha INT NOT NULL,
Id_instructor INT NOT NULL,

CONSTRAINT FK_ficha FOREIGN KEY (Id_ficha) REFERENCES gestion_fichas.fichas(Id_ficha),
CONSTRAINT FK_instructor FOREIGN KEY (Id_instructor) REFERENCES gestion_fichas.instructores(Id_instructor)
);