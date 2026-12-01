--Apartado 4: realizacion busquedas--
--Busquedad N1. valores de las capturas con la fecha, los umbrales UP1 y Down1 y el nombre senor
SELECT cv.valor, cv.fecha, p.umbralUp1, p.umbralDown1, s.nombre 
FROM capturaValor AS cv 
INNER JOIN sensor AS s ON cv.sensorId = s.id 
INNER JOIN parametro AS p ON cv.parametroId 

--Busquedad N2. solo los valores que genera una alarma, por encima de umbral UP1 o or debajo Down1
SELECT cv.valor, cv.fecha, p.umbralUp1, p.umbralDown1, s.nombre 
FROM capturaValor AS cv 
INNER JOIN sensor AS s ON cv.sensorId = s.id 
INNER JOIN parametro AS p ON cv.parametroId = p.id 
WHERE cv.valor > p.umbralUp1 OR cv.valor < p.umbralDown1;

