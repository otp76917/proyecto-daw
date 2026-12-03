DROP DATABASE IF EXISTS insulinapp;
CREATE DATABASE IF NOT EXISTS insulinapp;

USE insulinapp;

CREATE TABLE usuario(
    idUsuario INT NOT NULL AUTO_INCREMENT,
    nomUsuario VARCHAR(16) NOT NULL,
    pwd VARCHAR(200) NOT NULL,
    email VARCHAR(250) NOT NULL,
    nombre VARCHAR(250) NOT NULL,
    fechaNacimiento DATE NOT NULL,
    sexo ENUM('H','M','O') NOT NULL,
    telefono VARCHAR(15) NOT NULL,
    tipoUsuario TINYINT NOT NULL,
    CONSTRAINT pkUsuario PRIMARY KEY (idUsuario),
    CONSTRAINT unNomUsuario UNIQUE(nomUsuario),
    CONSTRAINT unEmail UNIQUE(email),
    CONSTRAINT chkTipoUsuario CHECK(tipoUsuario IN (0,1,2)),
	CONSTRAINT chkPwd CHECK(pwd <> ''),
	CONSTRAINT chkNombre CHECK(nombre<>''),
    CONSTRAINT chkEmail CHECK(email<>'')
);

CREATE TABLE registro(
    idRegistro INT NOT NULL AUTO_INCREMENT,
    fechaRegistro DATE NOT NULL,
    lenta TINYINT NOT NULL,
    deporte TINYINT NOT NULL,
    idUsuario INT NOT NULL,
    CONSTRAINT pkRegistro PRIMARY KEY(idRegistro),
    CONSTRAINT fkRegistroUsuario FOREIGN KEY(idUsuario) REFERENCES usuario(idUsuario) ON UPDATE CASCADE,
    CONSTRAINT unRegistro UNIQUE(fechaRegistro, idUsuario),
    CONSTRAINT chkLenta CHECK(lenta BETWEEN 0 AND 100),
    CONSTRAINT chkDeporte CHECK(deporte BETWEEN 1 AND 5)
);
CREATE TABLE comida(
    idComida INT NOT NULL AUTO_INCREMENT,
    idRegistro INT NOT NULL,
    horaComida TIME NOT NULL,
    racion TINYINT NOT NULL,
    insulina INT NOT NULL,
    gl1h INT NOT NULL,
    gl2h INT NOT NULL,
    CONSTRAINT pkComida PRIMARY KEY(idComida),
    CONSTRAINT fkComidaRegistro FOREIGN KEY(idRegistro) REFERENCES registro(idRegistro) ON UPDATE CASCADE,
    CONSTRAINT unRegistroHora UNIQUE(idRegistro, horaComida),
    CONSTRAINT chkRacion CHECK(racion BETWEEN 1 AND 100),
    CONSTRAINT chkInsulina CHECK(insulina>=0),
    CONSTRAINT chkGl1h CHECK(gl1h>=0),
    CONSTRAINT chkGl2h CHECK(gl2h>=0)
);

CREATE TABLE hipoglucemia(
    idHipo INT NOT NULL AUTO_INCREMENT,
    idRegistro INT NOT NULL,
	horaHipo TIME NOT NULL,
    glucosaHipo INT NOT NULL,
    CONSTRAINT pkHipoglucemia PRIMARY KEY(idHipo),
    CONSTRAINT fkHipoRegistro FOREIGN KEY(idRegistro) REFERENCES registro(idRegistro) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT unHipoglucemia UNIQUE(idRegistro, horaHipo),
    CONSTRAINT chkGlucosaHipo CHECK(glucosaHipo>=0)
);

CREATE TABLE hiperglucemia(
    idHiper INT NOT NULL AUTO_INCREMENT,
    idRegistro INT NOT NULL,
	horaHiper TIME NOT NULL,
    glucosaHiper INT NOT NULL,
    correccion INT NOT NULL,
    CONSTRAINT pkHiperglucemia PRIMARY KEY(idHiper),
    CONSTRAINT fkHiperRegistro FOREIGN KEY(idRegistro) REFERENCES registro(idRegistro) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT unHiperglucemia UNIQUE(idRegistro, horaHiper),
    CONSTRAINT chkGlucosaHiper CHECK(glucosaHiper>=0)
);