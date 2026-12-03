-- Toca-Review | MySQL 8 | esquema relacional MVP
-- Mantém as entidades centrais do diagrama enviado e acrescenta as relações
-- necessárias aos RF21-RF23 e RF30 do documento de requisitos.
CREATE DATABASE IF NOT EXISTS toca_review CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE toca_review;

CREATE TABLE Usuario (
  idUsuario INT AUTO_INCREMENT PRIMARY KEY,
  Nome VARCHAR(100) NOT NULL,
  DataNasc DATE NULL,
  Email VARCHAR(150) NOT NULL UNIQUE,
  SenhaHash VARCHAR(255) NOT NULL,
  FotoPerfil VARCHAR(255) NULL,
  Bio VARCHAR(280) NULL,
  DataCadastro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE Artista (
  idArtista INT AUTO_INCREMENT PRIMARY KEY,
  Nome VARCHAR(150) NOT NULL UNIQUE
);
CREATE TABLE Album (
  idAlbum INT AUTO_INCREMENT PRIMARY KEY,
  Titulo VARCHAR(150) NOT NULL,
  AnoLancamento YEAR NULL,
  Capa VARCHAR(255) NULL,
  Artista_idArtista INT NOT NULL,
  CONSTRAINT fk_album_artista FOREIGN KEY (Artista_idArtista) REFERENCES Artista(idArtista),
  INDEX idx_album_titulo (Titulo), INDEX idx_album_ano (AnoLancamento)
);
CREATE TABLE Musica (
  idMusica INT AUTO_INCREMENT PRIMARY KEY,
  Titulo VARCHAR(150) NOT NULL,
  NumeroFaixa INT NOT NULL,
  Album_idAlbum INT NOT NULL,
  CONSTRAINT fk_musica_album FOREIGN KEY (Album_idAlbum) REFERENCES Album(idAlbum),
  UNIQUE KEY uq_faixa_album (Album_idAlbum, NumeroFaixa)
);
CREATE TABLE Genero (
  idGenero INT AUTO_INCREMENT PRIMARY KEY,
  Nome VARCHAR(60) NOT NULL UNIQUE
);
CREATE TABLE Album_has_Genero (
  Album_idAlbum INT NOT NULL,
  Genero_idGenero INT NOT NULL,
  PRIMARY KEY (Album_idAlbum, Genero_idGenero),
  FOREIGN KEY (Album_idAlbum) REFERENCES Album(idAlbum) ON DELETE CASCADE,
  FOREIGN KEY (Genero_idGenero) REFERENCES Genero(idGenero) ON DELETE CASCADE
);
CREATE TABLE Musica_has_Genero (
  Musica_idMusica INT NOT NULL,
  Genero_idGenero INT NOT NULL,
  PRIMARY KEY (Musica_idMusica, Genero_idGenero),
  FOREIGN KEY (Musica_idMusica) REFERENCES Musica(idMusica) ON DELETE CASCADE,
  FOREIGN KEY (Genero_idGenero) REFERENCES Genero(idGenero) ON DELETE CASCADE
);
-- Avaliação unificada: exatamente um alvo (álbum OU música), evitando duas FKs
-- opcionais inconsistentes na mesma avaliação. A nota no documento é DECIMAL(3,1).
CREATE TABLE Avaliacao (
  idAvaliacao INT AUTO_INCREMENT PRIMARY KEY,
  Nota DECIMAL(3,1) NOT NULL,
  Texto TEXT NULL,
  DataAvaliacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  Status ENUM('publicada','oculta','removida') NOT NULL DEFAULT 'publicada',
  Usuario_idUsuario INT NOT NULL,
  Album_idAlbum INT NULL,
  Musica_idMusica INT NULL,
  CONSTRAINT chk_avaliacao_alvo CHECK ((Album_idAlbum IS NOT NULL AND Musica_idMusica IS NULL) OR (Album_idAlbum IS NULL AND Musica_idMusica IS NOT NULL)),
  CONSTRAINT chk_avaliacao_nota CHECK (Nota >= 0.5 AND Nota <= 5.0),
  FOREIGN KEY (Usuario_idUsuario) REFERENCES Usuario(idUsuario) ON DELETE CASCADE,
  FOREIGN KEY (Album_idAlbum) REFERENCES Album(idAlbum),
  FOREIGN KEY (Musica_idMusica) REFERENCES Musica(idMusica),
  UNIQUE KEY uq_usuario_album (Usuario_idUsuario, Album_idAlbum),
  UNIQUE KEY uq_usuario_musica (Usuario_idUsuario, Musica_idMusica),
  INDEX idx_avaliacao_album (Album_idAlbum, Status), INDEX idx_avaliacao_musica (Musica_idMusica, Status)
);
-- Relação social RF21/RF22; usuário não pode seguir a si mesmo.
CREATE TABLE Seguir (
  Seguidor_idUsuario INT NOT NULL,
  Seguido_idUsuario INT NOT NULL,
  DataSeguir DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (Seguidor_idUsuario, Seguido_idUsuario),
  CHECK (Seguidor_idUsuario <> Seguido_idUsuario),
  FOREIGN KEY (Seguidor_idUsuario) REFERENCES Usuario(idUsuario) ON DELETE CASCADE,
  FOREIGN KEY (Seguido_idUsuario) REFERENCES Usuario(idUsuario) ON DELETE CASCADE
);
-- RF30: histórico independente de avaliação.
CREATE TABLE HistoricoAudicao (
  Usuario_idUsuario INT NOT NULL,
  Musica_idMusica INT NOT NULL,
  DataAudicao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (Usuario_idUsuario, Musica_idMusica),
  FOREIGN KEY (Usuario_idUsuario) REFERENCES Usuario(idUsuario) ON DELETE CASCADE,
  FOREIGN KEY (Musica_idMusica) REFERENCES Musica(idMusica) ON DELETE CASCADE
);
-- Índice operacional para feed e cálculo de médias.
CREATE INDEX idx_avaliacao_data ON Avaliacao(DataAvaliacao);
