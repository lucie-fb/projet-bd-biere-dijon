--On créer tout d'abord les tables quartiers et bières car elles n'ont pas besoin de tables avant elles pour exister.

DROP  TABLE IF EXISTS prix;
DROP  TABLE IF EXISTS bar;
DROP  TABLE IF EXISTS quartier;
DROP  TABLE IF EXISTS biere;

CREATE TABLE quartier (
    id_quartier SERIAL PRIMARY KEY,
    nom_quartier VARCHAR(255) NOT NULL UNIQUE
)

CREATE TABLE bière (
    id_biere SERIAL PRIMARY KEY,
    nom_biere TEXT NOT NULL UNIQUE,
    type_biere TEXT NOT NULL,
    degres_alcool NUMERIC (3,1) NOT NULL CHECK (degres_alcool >= 0),
    categorie TEXT NOT NULL
)

CREATE TABLE bar (
    id_bar SERIAL PRIMARY KEY,
    nom_bar TEXT NOT NULL UNIQUE,
    adresse TEXT NOT NULL,
    id_quartier INT NOT NULL,
    FOREIGN KEY id_quartier REFERENCES (id)quartier
)

CREATE TABLE PRIX (
    id_bar INT REFERENCES (id)bar ON DELETE CASCADE, -- clé étrangère vers la table bar
    id_biere INT REFERENCES (id)biere ON DELETE CASCADE, --clé étrangère vers la table bière
    prix NUMERIC(4, 2) NOT NULL CHECK (prix >= 1.00),
    PRIMARY KEY (id_bar, id_biere)
)