DROP TABLE IF EXISTS salle_cours;
DROP TABLE IF EXISTS type_salle;

CREATE TABLE type_salle (
    id_type_salle INT AUTO_INCREMENT,
    nom_type_salle VARCHAR(50),
    type_cours VARCHAR(50),
    PRIMARY KEY (id_type_salle)
);

CREATE TABLE salle_cours (
    id_salle INT AUTO_INCREMENT,
    nom_salle VARCHAR(50),
    etage INT,
    nb_max_etudiants INT,
    surface INT,
    nb_prises_courant INT,
    nb_machines INT,
    batiment CHAR,
    type_salle_id INT,
    photo VARCHAR(50),
    PRIMARY KEY (id_salle),
    FOREIGN KEY (type_salle_id) REFERENCES type_salle(id_type_salle)
);

INSERT INTO type_salle(id_type_salle, nom_type_salle, type_cours)
VALUES (NULL, 'Sans machine', 'TD'),
       (NULL, 'Amphi', 'CM'),
       (NULL, 'TP_machine', 'TP'),
       (NULL, 'TP_reseau', 'TP'),
       (NULL, 'Salle des profs', NULL);



INSERT INTO salle_cours (id_salle, nom_salle, etage, nb_max_etudiants, surface , nb_prises_courant, nb_machines, batiment, type_salle_id, photo)
VALUES (NULL, 'Salle 007', 0, 30, 100, 25, 35, 'E', 3, '007.jpg'),
       (NULL, 'Salle 009', 0, 25, 102, 25, 35, 'E', 3, '009.jpg'),
       (NULL, 'Salle 101', 1, 30, 100, 25, 35, 'E', 3, '101.jpg'),
       (NULL, 'Salle 102', 1, 25, 102, 25, 35, 'E', 3, '102.jpg'),
       (NULL, 'Salle 103', 1, 28, 104, 25, 35, 'E', 4, '103.jpg'),
       (NULL, 'Salle 104', 1, 24, 105, 25, 35, 'E', 3, '104.jpg'),
       (NULL, 'Salle 105', 1, 28, 98, 25, 35, 'E', 3, '105.jpg'),
       (NULL, 'Salle 106', 1, 23, 97, 25, 35, 'E', 3, '106.jpg'),
       (NULL, 'Salle 107', 1, 24, 96, 25, 35, 'E', 3, '107.jpg'),
       (NULL, 'Salle 108', 1, 24, 96, 25, 35, 'E', 5, '108.jpg'),
       (NULL, 'Salle 202', 2, 28, 110, 30, 35, 'E', 3, '202.jpg'),
       (NULL, 'Salle 203', 2, 27, 96, 10, 4, 'E', 1, ''),
       (NULL, 'Salle 204', 2, 29, 98, 10, 4, 'E', 1, '204.jpg'),
       (NULL, 'Salle 205', 2, 27, 93, 10, 4, 'E', 1, '205.jpg'),
       (NULL, 'Salle 206', 2, 28, 102, 10, 4, 'E', 1, '206.jpg'),
       (NULL, 'Salle 207', 2, 30, 104, 10, 4, 'E', 1, '207.jpg'),
       (NULL, 'Salle 208', 2, 29, 107, 10, 4, 'E', 1, ''),
       (NULL, 'Salle 209', 2, 27, 95, 10, 4, 'E', 1, '209.jpg'),
       (NULL, 'Amphi 1', 0, 120, 500, 10, 15, 'F', 2, 'amphi1.jpg'),
       (NULL, 'Amphi 3', 0, 130, 600, 10, 15, 'D', 2, 'amphi3.jpg');

-- SELECT utiles pour des tests --

SELECT * FROM salle_cours;

SELECT * FROM type_salle;