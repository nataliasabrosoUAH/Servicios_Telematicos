USE iroom;

SELECT s.nombre, s.descripcion
FROM sensor AS s
LEFT JOIN capturaValor AS cv
ON s.id = cv.sensorId
WHERE cv.id IS NULL;