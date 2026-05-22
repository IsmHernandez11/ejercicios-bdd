-CREATE DATABASE ejercicios_bdd;

-- PREPARACION DE LA BASE DE DATOS

-- ELIMINAR TABLA SI EXISTE
DROP TABLE IF EXISTS estudiantes;

-- -------------------------

-- PARTE 1: CREAR LA TABLA
CREATE TABLE estudiantes(
    id_estudiante INT,
    nombres VARCHAR(50),
    apellidos VARCHAR(50),
    edad INT,
    curso VARCHAR(50),
    fecha_registro VARCHAR(10)
);

-- -------------------------

-- PARTE 2: LLAVE PRIMARIA
ALTER TABLE estudiantes 
ADD PRIMARY KEY (id_estudiante);

-- -------------------------

-- PARTE 3: INSERCION DE DATOS SIN CORREO
INSERT INTO estudiantes
VALUES
    (1, 'Juan', 'Perez', 20, 'Programacion', '2026-01-10'),
    (2, 'Maria', 'Lopez', 19, 'Base de Datos', '2026-01-12'),
    (3, 'Carlos', 'Gomez', 21, 'Programacion', '2026-01-15'),
    (4, 'Ana', 'Martinez', 18, 'Diseño Web', '2026-01-18'),
    (5, 'Luis', 'Rodriguez', 22, 'Redes', '2026-01-20'),
    (6, 'Sofia', 'Vera', 20, 'Base de Datos', '2026-01-22'),
    (7, 'Pedro', 'Mendoza', 23, 'Programacion', '2026-01-25'),
    (8, 'Camila', 'Castro', 19, 'Diseño Web', '2026-01-28'),
    (9, 'Diego', 'Torres', 24, 'Redes', '2026-02-01'),
    (10, 'Valeria', 'Sanchez', 18, 'Ofimatica', '2026-02-03'),
    (11, 'Juan', 'Perez', 20, 'Base de Datos', '2026-02-05'),
    (12, 'Maria', 'Lopez', 19, 'Programacion', '2026-02-08'),
    (13, 'Carlos', 'Gomez', 21, 'Redes', '2026-02-10'),
    (14, 'Ana', 'Martinez', 18, 'Ofimatica', '2026-02-12'),
    (15, 'Luis', 'Rodriguez', 22, 'Diseño Web', '2026-02-15');

-- -------------------------

-- PARTE 4: CONSULTAS SELECT

-- 1. MOSTRAR TODOS LOS REGISTROS
SELECT *
FROM estudiantes;

-- 2. MOSTRAR UNICAMENTE NOMBRES Y CURSO
SELECT nombres, curso
FROM estudiantes;

-- 3. MOSTRAR ESTUDIANTES MAYORES DE 18 AÑOS
SELECT *
FROM estudiantes
WHERE edad > 18;

-- 4. MOSTRAR ESTUDIANTES ENTRE 18 Y 25 AÑOS
SELECT *
FROM estudiantes
WHERE edad BETWEEN 18 AND 25;

-- 5. MOSTRAR ESTUDIANTES DEL CURSO BASE DE DATOS
SELECT *
FROM estudiantes
WHERE curso = 'Base de Datos';

-- 6. MOSTRAR ESTUDIANTES REGISTRADOS DESPUES DE 2026-03-01
SELECT *
FROM estudiantes
WHERE fecha_registro > '2026-03-01';

-- 7. MOSTRAR ESTUDIANTES REGISTRADOS ENTRE 2026-01-01 Y 2026-04-30
SELECT *
FROM estudiantes
WHERE fecha_registro BETWEEN '2026-01-01' AND '2026-04-30';

-- -------------------------

-- PARTE 5: UPDATE

-- 1. CAMBIAR EL CURSO DE UN ESTUDIANTE
UPDATE estudiantes
SET curso = 'Inteligencia Artificial'
WHERE id_estudiante = 1;

-- 2. CAMBIAR LA EDAD DE UN ESTUDIANTE
UPDATE estudiantes
SET edad = 21
WHERE id_estudiante = 2;

-- 3. CAMBIAR LA FECHA DE REGISTRO
UPDATE estudiantes
SET fecha_registro = '2026-03-05'
WHERE id_estudiante = 3;

-- 4. CAMBIAR VARIOS CAMPOS AL MISMO TIEMPO
UPDATE estudiantes
SET curso = 'Ciberseguridad',
    edad = 22,
    fecha_registro = '2026-04-12'
WHERE id_estudiante = 4;

-- 5. CAMBIAR EL CURSO DE OTRO ESTUDIANTE
UPDATE estudiantes
SET curso = 'Desarrollo Movil'
WHERE id_estudiante = 5;

-- -------------------------

-- PARTE 6: DELETE

-- 1. ELIMINAR UN ESTUDIANTE POR ID
DELETE FROM estudiantes
WHERE id_estudiante = 1;

-- 2. ELIMINAR OTRO ESTUDIANTE POR ID
DELETE FROM estudiantes
WHERE id_estudiante = 2;

-- 3. ELIMINAR ESTUDIANTES DE UN CURSO ESPECIFICO
DELETE FROM estudiantes
WHERE curso = 'Ofimatica';

-- 4. ELIMINAR ESTUDIANTES POR EDAD
DELETE FROM estudiantes
WHERE edad = 24;

-- 5. ELIMINAR ESTUDIANTES REGISTRADOS EN UNA FECHA ESPECIFICA
DELETE FROM estudiantes
WHERE fecha_registro = '2026-02-15';

-- VERIFICAR LOS REGISTROS RESTANTES
SELECT *
FROM estudiantes;

-- ELIMINAR ESTUDIANTES MENORES DE 19 AÑOS
DELETE FROM estudiantes
WHERE edad < 19;

-- -------------------------

-- PARTE 7: MODIFICACION DE LA TABLA

-- AGREGAR UNA NUEVA COLUMNA PARA GUARDAR EL CORREO ELECTRONICO
ALTER TABLE estudiantes
ADD COLUMN correo VARCHAR(100);

-- VERIFICAR LA ESTRUCTURA DE LA TABLA EN POSTGRESQL
SELECT column_name, data_type, character_maximum_length
FROM information_schema.columns
WHERE table_name = 'estudiantes';

-- VERIFICAR LOS REGISTROS CON LA NUEVA COLUMNA
SELECT *
FROM estudiantes;

-- -------------------------

-- PARTE 8: ACTUALIZAR CORREOS DE LOS ESTUDIANTES

UPDATE estudiantes
SET correo = CASE id_estudiante
    WHEN 3 THEN 'carlos.gomez@gmail.com'
    WHEN 5 THEN 'luis.rodriguez@gmail.com'
    WHEN 6 THEN 'sofia.vera@gmail.com'
    WHEN 7 THEN 'pedro.mendoza@gmail.com'
    WHEN 8 THEN 'camila.castro@gmail.com'
    WHEN 11 THEN 'juan.perez.bd@gmail.com'
    WHEN 12 THEN 'maria.lopez.prog@gmail.com'
    WHEN 13 THEN 'carlos.gomez.redes@gmail.com'
END
WHERE id_estudiante IN (3, 5, 6, 7, 8, 11, 12, 13);

-- UPDATE ACTUALIZADOS CON LA COLUMNA CORREO

-- 1. CAMBIAR EL CORREO DE UN ESTUDIANTE
UPDATE estudiantes
SET correo = 'carlos.nuevo@gmail.com'
WHERE id_estudiante = 3;

-- 2. CAMBIAR CURSO Y CORREO
UPDATE estudiantes
SET curso = 'Inteligencia Artificial',
    correo = 'luis.ia@gmail.com'
WHERE id_estudiante = 5;

-- 3. CAMBIAR EDAD Y CORREO
UPDATE estudiantes
SET edad = 22,
    correo = 'sofia.nuevo@gmail.com'
WHERE id_estudiante = 6;

-- 4. CAMBIAR FECHA DE REGISTRO Y CORREO
UPDATE estudiantes
SET fecha_registro = '2026-03-05',
    correo = 'pedro.registro@gmail.com'
WHERE id_estudiante = 7;

-- 5. CAMBIAR VARIOS CAMPOS AL MISMO TIEMPO
UPDATE estudiantes
SET curso = 'Ciberseguridad',
    edad = 23,
    fecha_registro = '2026-04-12',
    correo = 'camila.ciberseguridad@gmail.com'
WHERE id_estudiante = 8;

-- SELECT ACTUALIZADOS CON LA COLUMNA CORREO

-- 1. MOSTRAR TODOS LOS REGISTROS CON CORREO
SELECT *
FROM estudiantes;

-- 2. MOSTRAR NOMBRES, CURSO Y CORREO
SELECT nombres, curso, correo
FROM estudiantes;

-- 3. MOSTRAR ESTUDIANTES MAYORES DE 18 AÑOS CON SU CORREO
SELECT nombres, apellidos, edad, correo
FROM estudiantes
WHERE edad > 18;

-- 4. MOSTRAR ESTUDIANTES DEL CURSO BASE DE DATOS CON SU CORREO
SELECT nombres, apellidos, curso, correo
FROM estudiantes
WHERE curso = 'Base de Datos';

-- 5. MOSTRAR ESTUDIANTES REGISTRADOS DESPUES DE 2026-03-01 CON SU CORREO
SELECT nombres, apellidos, fecha_registro, correo
FROM estudiantes
WHERE fecha_registro > '2026-03-01';

-- -------------------------

-- PARTE 9: CONSULTAS CON FECHAS

-- INSERT EXTRA PARA TENER UN REGISTRO EXACTO EN 2026-03-15
INSERT INTO estudiantes
VALUES (
    16,
    'Daniel',
    'Morales',
    20,
    'Programacion',
    '2026-03-15',
    'daniel.morales@gmail.com'
);

-- 1. MOSTRAR ESTUDIANTES REGISTRADOS DESPUES DE 2026-02-01
SELECT *
FROM estudiantes
WHERE fecha_registro > '2026-02-01';

-- 2. MOSTRAR ESTUDIANTES REGISTRADOS ANTES DE 2026-05-01
SELECT *
FROM estudiantes
WHERE fecha_registro < '2026-05-01';

-- 3. MOSTRAR ESTUDIANTES REGISTRADOS ENTRE DOS FECHAS
SELECT *
FROM estudiantes
WHERE fecha_registro BETWEEN '2026-01-15' AND '2026-03-15';

-- 4. MOSTRAR ESTUDIANTES REGISTRADOS EXACTAMENTE EN 2026-03-15
SELECT *
FROM estudiantes
WHERE fecha_registro = '2026-03-15';

-- 5. MOSTRAR ESTUDIANTES DEL CURSO PROGRAMACION REGISTRADOS DESPUES DE 2026-01-01
SELECT *
FROM estudiantes
WHERE curso = 'Programacion'
AND fecha_registro > '2026-01-01';