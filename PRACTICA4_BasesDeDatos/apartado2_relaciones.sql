USE iroom;

-- Relaciones de capturaValor

ALTER TABLE capturaValor
ADD FOREIGN KEY (sensorId)
REFERENCES sensor (id);

ALTER TABLE capturaValor
ADD FOREIGN KEY (parametroId)
REFERENCES parametro (id);

-- Relaciones de capturaImagen

ALTER TABLE capturaImagen
ADD FOREIGN KEY (sensorId)
REFERENCES sensor (id);

ALTER TABLE capturaImagen
ADD FOREIGN KEY (parametroId)
REFERENCES parametro (id);

-- Relaciones de alarma

ALTER TABLE alarma
ADD FOREIGN KEY (sensorId)
REFERENCES sensor (id);