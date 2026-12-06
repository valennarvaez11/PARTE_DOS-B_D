-- Borramos el esquema publico

DROP SCHEMA public;

-- Creamos el esquema para la base de datos 

CREATE SCHEMA IF NOT EXISTS veterinaria;

-- Creamos el tipo de dato ENUM para la entidad mascota

CREATE TYPE veterinaria.especie_mascota AS ENUM (
			'Perro',
			'Gato',
			'Ave',
			'Roedor',
			'Otro'
);

-- Creamos el tipo de dato ENUM para la entidad cita

CREATE TYPE veterinaria.estado_cita AS ENUM (
			'Programada',
			'Atendida',
			'Cancelada',
			'No asistio'
);

-- Creamos el tipo de dato ENUM para la entidad especialidad

CREATE TYPE veterinaria.especialidad AS ENUM (
			'Cirugia',
			'Dermatologia',
			'Odontologia'
);

-- Creamos la tabla para la entidad independiente propietario

CREATE TABLE IF NOT EXISTS veterinaria.propietarios(
Id_propietario INT UNIQUE NOT NULL primary key,
Nombre_propietario VARCHAR (50) NOT NULL,
Telefono VARCHAR (10) NOT NULL,
Correo VARCHAR (30) NOT NULL
);

-- Creamos la tabla para la entidad independiente veterinario

CREATE TABLE IF NOT EXISTS veterinaria.veterinarios(
Id_veterinario INT UNIQUE NOT NULL primary key,
Nombre_veterinario VARCHAR (50) NOT NULL,
Tarjeta_profecional INT NOT NULL
);

-- Creamos la tabla para la entidad independiente especialidad

CREATE TABLE IF NOT EXISTS veterinaria.especialidades(
Id_especialidad INT UNIQUE NOT NULL primary key,
Nombre_especialidad veterinaria.especialidad NOT NULL
);

-- Creamos la tabla para la entidad independiente medicamentos

CREATE TABLE IF NOT EXISTS veterinaria.medicamentos(
Id_medicamento INT UNIQUE NOT NULL primary key,
Cantidad_medicamento INT NOT NULL,
Nombre_medicamento VARCHAR (50)
);


-- Creamos la tabla para la entidad dependiente mascotas

CREATE TABLE IF NOT EXISTS veterinaria.mascotas(
Id_mascota INT UNIQUE NOT NULL primary key,
Nombre_mascota VARCHAR (15) NOT NULL,
Especie veterinaria.especie_mascota NOT NULL,
Raza VARCHAR (15) NOT NULL,
Fecha_nacimiento DATE NOT NULL,
Peso_kgr DECIMAL (10,2) NOT NULL,
Id_propietario INT NOT NULL,

CONSTRAINT FK_propietario FOREIGN KEY (Id_propietario) REFERENCES veterinaria.propietarios(Id_propietario)
);

-- Creamos la tabla para la entidad dependiente multiple cita

CREATE TABLE IF NOT EXISTS veterinaria.citas(
Id_cita INT UNIQUE NOT NULL primary key,
Fecha_cita DATE NOT NULL,
Hora_cita TIME NOT NULL,
Motivo TEXT NOT NULL,
Estado veterinaria.estado_cita NOT NULL,
Costo_cita DECIMAL (10,2) NOT NULL,
Id_mascota INT NOT NULL,
Id_veterinario INT NOT NULL,

CONSTRAINT FK_mascota FOREIGN KEY (Id_mascota) REFERENCES veterinaria.mascotas(Id_mascota),
CONSTRAINT FK_veterinario FOREIGN KEY (Id_veterinario) REFERENCES veterinaria.veterinarios(Id_veterinario)
);

-- Creamos la tabla para le entidad dependiente multiple Formulas

CREATE TABLE IF NOT EXISTS veterinaria.formulas(
Id_formula INT UNIQUE NOT NULL primary key,
Dosis_medicamento  VARCHAR (50) NOT NULL,
Dias_tratamiento INT NOT NULL,
Id_medicamento INT NOT NULL,
Id_cita INT NOT NULL,

CONSTRAINT FK_medicamento FOREIGN KEY (Id_medicamento) REFERENCES veterinaria.medicamentos(Id_medicamento),
CONSTRAINT FK_cita FOREIGN KEY (Id_cita) REFERENCES veterinaria.citas(Id_cita)
);

-- Creamos la tabla para la entidad dependiente multiple veterinario_especialidad

CREATE TABLE IF NOT EXISTS veterinaria.veterinario_especialidades(
Id_veterinario_especialidad INT UNIQUE NOT NULL primary key,
Id_veterinario INT NOT NULL,
Id_especialidad INT NOT NULL,

CONSTRAINT FK_veterinario FOREIGN KEY (Id_veterinario) REFERENCES veterinaria.veterinarios(Id_veterinario),
CONSTRAINT FK_especialidad FOREIGN KEY (Id_especialidad) REFERENCES veterinaria.especialidades(Id_especialidad)
);