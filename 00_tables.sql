CREATE TABLE ARTISTI (
    id_artista INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cognome VARCHAR(100) NOT NULL,
    tipo VARCHAR(50),          
    paese VARCHAR(50),
    data_nascita DATE
);


CREATE TABLE CASE_PRODUTTRICI (
    id_casa INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    paese VARCHAR(50),
    anno_fondazione YEAR
);


CREATE TABLE ALBUM (
    id_album INT PRIMARY KEY,
    titolo VARCHAR(100) NOT NULL,
    data_pubblicazione DATE,
    id_casa INT,
    FOREIGN KEY (id_casa) REFERENCES CASE_PRODUTTRICI(id_casa)
);


CREATE TABLE BRANI (
    id_brano INT PRIMARY KEY,
    titolo VARCHAR(100) NOT NULL,
    durata TIME,               
    id_album INT,
    FOREIGN KEY (id_album) REFERENCES ALBUM(id_album)
);


CREATE TABLE Partecipa  (
    id_artista INT,
    id_brano INT,
    ruolo VARCHAR(50),        
    PRIMARY KEY (id_artista, id_brano),
    FOREIGN KEY (id_artista) REFERENCES ARTISTI(id_artista),
    FOREIGN KEY (id_brano) REFERENCES BRANI(id_brano)
);
