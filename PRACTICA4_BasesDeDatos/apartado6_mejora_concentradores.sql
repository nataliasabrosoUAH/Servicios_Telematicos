USE iroom;

SELECT c.nombre AS concentrador, COUNT(s.id) AS total_sensores
FROM concentrador AS c
LEFT JOIN sensor AS s ON c.id = s.concentradorId
GROUP BY c.id, c.nombre;