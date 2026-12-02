--APARTADO 5:MEJORA--
--PARTE 1: vista con las capturas que generan alarma--
--guardamos la busqueda 2 el apartado 4 en la basee dedatos--

CREATE VIEW vista_alarmas AS 
SELECT s.nombre AS sensor, p.nombre AS parametro, cv.valor, cv.fecha, p.umbralUP1, p.umbralDown1 
FROM capturaValor AS cv 
INNER JOIN sensor AS s ON cv.sensorId = s.id 
INNER JOIN parametro AS p ON cv.parametroId = p.id
 WHERE cv.valor > p.umbralUp1 OR cv.valor < p.umbralDown1;
 -- se consulta con:--
SELECT * FROM vista_alarmas;
--PARTE 2.1: busqueda estadisticas
SELECT s.nombre AS sensor, p.nombre AS parametro, COUNT(*) AS capturas, AVG(cv.valor) AS media, MAX(cv.valor) AS maximo, MIN(cv.valor) AS minimo 
FROM capturaValor AS cv 
INNER JOIN sensor AS s ON cv.sensorId = s.id 
INNER JOIN parametro AS p ON cv.parametroId = p.id 
GROUP BY s.nombre, p.nombre 
ORDER BY s.nombre;

--PARTE 2.2: numero alarmas en cada estado--
SELECT estado, COUNT(*) AS total 
FROM alarma 
GROUP BY estado;