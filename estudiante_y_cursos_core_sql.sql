INSERT INTO estudiantes(nombre, edad)
VALUES("Alex", 19),
	  ("Anna", 20),
      ("Elizabeth", 21),
      ("Christian", 20),
      ("Maria", 19);
      
INSERT INTO estudiantes(nombre, edad)
VALUES("John", 18),
	  ("Leon", 20),
      ("Walter", 23),
      ("Jane", 20),
      ("Lucas", 19);
SELECT * FROM estudiantes;
      
INSERT INTO cursos(nombre, duracion)
VALUES("Programacion", "6 meses"), -- 1
	  ("Matematicas", "12 meses"),-- 2
      ("Diseno", "6 meses"), -- 3
      ("Artes Visuales", "12 meses"); -- 4
      
INSERT INTO inscripciones(id_estudiante, id_curso)
VALUES(3, 1),
	  (3, 3),
      (1, 3),
      (1, 2),
      (2, 4),
      (2, 1),
      (5, 3),
      (3, 4);
      
 -- muestra la info de los estudiantes y en que cursos estan inscritos
SELECT estudiantes.id AS id_estudiante,
	   estudiantes.nombre,
       cursos.nombre AS nombre_curso
FROM estudiantes
LEFT JOIN inscripciones ON estudiantes.id = inscripciones.id_estudiante
LEFT JOIN cursos ON inscripciones.id_curso = cursos.id
ORDER BY estudiantes.id;

-- muetra a los estudiantes de un curso con criterio de busqueda de nombre del curso
SELECT estudiantes.id AS id_estudiante,
	   estudiantes.nombre
FROM estudiantes
JOIN inscripciones ON estudiantes.id = inscripciones.id_estudiante
JOIN cursos ON inscripciones.id_curso = cursos.id
WHERE cursos.nombre = "Programacion";


-- muestra los cursos en los que esta inscrito un estudiante
SELECT cursos.id,
	   cursos.nombre AS nombre_curso -- ,
     --  estudiantes.nombre AS nombre_estudiante quitar comentarios para ver el nombre de estudiante 
FROM cursos
JOIN inscripciones ON cursos.id = inscripciones.id_curso
JOIN estudiantes ON inscripciones.id_estudiante = estudiantes.id
WHERE estudiantes.nombre = "Elizabeth";


-- cuenta la cantidad de inscritos por cada curso
SELECT cursos.id AS id_curso,
	   cursos.nombre AS nombre_curso,
       COUNT(estudiantes.id) AS numero_de_inscripciones
FROM cursos
JOIN inscripciones ON inscripciones.id_curso = cursos.id 
JOIN estudiantes ON estudiantes.id = inscripciones.id_estudiante
GROUP BY cursos.id;

-- muestra a los estudiantes no inscritos en ningun curso
SELECT e.id AS id_estudiantes,
	   e.nombre
FROM estudiantes e
LEFT JOIN inscripciones i ON i.id_estudiante = e.id
LEFT JOIN cursos c ON c.id = i.id_curso
WHERE c.nombre IS NULL;



       