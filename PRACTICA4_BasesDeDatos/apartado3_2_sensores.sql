USE iroom;

-- Creacion de las tablas

CREATE TABLE sensores2 (
    fecha DATETIME NOT NULL,
    sensor VARCHAR(50) NOT NULL,
    valor DECIMAL(12,4) NOT NULL
);

CREATE TABLE sensores3 (
    fecha DATETIME NOT NULL,
    sensor VARCHAR(50) NOT NULL,
    valor DECIMAL(12,4) NOT NULL
);

-- Importacion del fichero v1

LOAD DATA INFILE '/var/lib/mariadb/datos_iroom_sensors v1.txt'
INTO TABLE sensores2
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY "'"
LINES STARTING BY '('
TERMINATED BY ')';

-- Importacion del fichero v2

LOAD DATA INFILE '/var/lib/mariadb/datos_iroom_sensors v2.txt'
INTO TABLE sensores3
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY "'"
LINES TERMINATED BY '\n';

-- Comprobacion de los datos

SELECT COUNT(*) FROM sensores2;
SELECT * FROM sensores2 LIMIT 10;

SELECT COUNT(*) FROM sensores3;
SELECT * FROM sensores3 LIMIT 10;