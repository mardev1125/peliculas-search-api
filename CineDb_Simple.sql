CREATE DATABASE CineDb;
GO

USE CineDb;
GO

-- Tablas principales
CREATE TABLE AppUser (
    app_user_id INT IDENTITY(1,1) PRIMARY KEY,
    external_id NVARCHAR(120) NOT NULL UNIQUE,
    created_at DATETIME2(0) DEFAULT SYSUTCDATETIME()
);

CREATE TABLE Genre (
    genre_id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE Language (
    language_id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(80) NOT NULL UNIQUE,
    iso_code CHAR(5) NULL UNIQUE
);

CREATE TABLE Tag (
    tag_id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE Movie (
    movie_id INT IDENTITY(1,1) PRIMARY KEY,
    slug VARCHAR(64) NOT NULL UNIQUE,
    title NVARCHAR(160) NOT NULL,
    director NVARCHAR(160) NULL,
    release_year SMALLINT NULL,
    duration_minutes SMALLINT NULL,
    genre_id INT NOT NULL,
    language_id INT NOT NULL,
    rating DECIMAL(3,1) NULL,
    rent_price DECIMAL(10,2) NOT NULL,
    buy_price DECIMAL(10,2) NOT NULL,
    cover_url NVARCHAR(512) NULL,
    synopsis NVARCHAR(MAX) NULL,
    status VARCHAR(16) NOT NULL DEFAULT 'draft',
    created_at DATETIME2(0) DEFAULT SYSUTCDATETIME(),
    updated_at DATETIME2(0) DEFAULT SYSUTCDATETIME(),
    FOREIGN KEY (genre_id) REFERENCES Genre(genre_id),
    FOREIGN KEY (language_id) REFERENCES Language(language_id),
    CHECK (status IN ('draft', 'review', 'published'))
);

CREATE TABLE Movie_Tag (
    movie_id INT NOT NULL,
    tag_id INT NOT NULL,
    PRIMARY KEY (movie_id, tag_id),
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY (tag_id) REFERENCES Tag(tag_id)
);

CREATE TABLE UserTransaction (
    transaction_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    app_user_id INT NOT NULL,
    movie_id INT NOT NULL,
    txn_type VARCHAR(10) NOT NULL,
    price_amount DECIMAL(10,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'EUR',
    valid_until DATETIME2(0) NULL,
    created_at DATETIME2(0) DEFAULT SYSUTCDATETIME(),
    FOREIGN KEY (app_user_id) REFERENCES AppUser(app_user_id),
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    CHECK (txn_type IN ('buy', 'rent'))
);

CREATE TABLE Watchlist (
    app_user_id INT NOT NULL,
    movie_id INT NOT NULL,
    added_at DATETIME2(0) DEFAULT SYSUTCDATETIME(),
    PRIMARY KEY (app_user_id, movie_id),
    FOREIGN KEY (app_user_id) REFERENCES AppUser(app_user_id),
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id)
);

-- Índices
CREATE INDEX IX_Movie_GenreLanguage ON Movie(genre_id, language_id);
CREATE INDEX IX_Movie_Search ON Movie(title, director);
CREATE INDEX IX_UserTransaction_User ON UserTransaction(app_user_id, created_at DESC);

-- Datos iniciales
INSERT INTO Genre (name) VALUES 
('Drama'), ('Acción'), ('Comedia'), ('Terror'), ('Romance'), 
('Ciencia Ficción'), ('Aventura'), ('Thriller'), ('Animación'), ('Documental');

INSERT INTO Language (name, iso_code) VALUES 
('Español', 'es'), ('Inglés', 'en'), ('Francés', 'fr'), 
('Alemán', 'de'), ('Italiano', 'it'), ('Japonés', 'ja');

INSERT INTO Tag (name) VALUES 
('Premiada'), ('Mexicano'), ('Netflix'), ('Clásico'), ('Independiente'), ('4K');

INSERT INTO Movie (slug, title, director, release_year, duration_minutes, genre_id, language_id, rating, rent_price, buy_price, cover_url, synopsis, status)
VALUES 
('roma', 'Roma', 'Alfonso Cuarón', 2018, 135, 1, 1, 8.5, 3.99, 12.99, 
 'https://image.tmdb.org/t/p/w500/example.jpg',
 'Crónica de una familia mexicana en los años 70.', 'published'),
('parasite', 'Parasite', 'Bong Joon-ho', 2019, 132, 8, 2, 9.0, 4.99, 14.99,
 'https://image.tmdb.org/t/p/w500/example2.jpg',
 'Una familia pobre se infiltra en la vida de una familia rica.', 'published'),
('interstellar', 'Interstellar', 'Christopher Nolan', 2014, 169, 6, 2, 8.6, 3.99, 9.99,
 'https://image.tmdb.org/t/p/w500/example3.jpg',
 'Un grupo de exploradores viaja a través de un agujero de gusano.', 'published');

INSERT INTO Movie_Tag (movie_id, tag_id) VALUES 
(1, 1), (1, 2), (1, 3),
(2, 1), (2, 4),
(3, 1), (3, 6);

PRINT 'Base de datos CineDb creada exitosamente con ' + CAST((SELECT COUNT(*) FROM Movie) AS VARCHAR) + ' películas.';
GO