-- Creating tables for my database

-- Table to represent record labels
CREATE TABLE `record_labels` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(64) NOT NULL,
    `founding_year` YEAR NOT NULL,
    `headquarter_location` VARCHAR(64) NOT NULL
);

-- Table to represent music artists
CREATE TABLE `artists` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(64) NOT NULL,
    `date_of_birth` DATE,
    `nationality` VARCHAR(32),
    `debut_year` YEAR NOT NULL,
    `type` SET('Singer', 'Rapper', 'Songwriter', 'Producer', 'Dancer'),
    `bio` TEXT,
    `record_label_id` INT,
    FOREIGN KEY (`record_label_id`) REFERENCES `record_labels`(`id`) ON DELETE CASCADE
);

-- Table to represent the albums released by various music artists
CREATE TABLE `albums` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(64) NOT NULL,
    `release_year` YEAR NOT NULL
);

-- Table to represent the songs released by various music artists
CREATE TABLE `songs` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(64) NOT NULL,
    `runtime` INT NOT NULL, -- In seconds
    `release_date` DATE NOT NULL,
    `genre` SET ('Pop', 'Blues', 'Jazz', 'R&B', 'Soul', 'Hip-hop', 'Rap', 'Rock', 'Soft Rock', 'Metal', 'EDM', 'Electro-Pop', 'Classical', 'K-pop', 'Ballad', 'Trap') NOT NULL,
    `album_id` INT, -- This attribute can be given a "null" value in the case that a song is released outside of an album.
    FOREIGN KEY (`album_id`) REFERENCES `albums`(`id`) ON DELETE CASCADE
);

-- Table to represent users
CREATE TABLE `users` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `username` VARCHAR(64) NOT NULL UNIQUE,
    `email` VARCHAR(128) NOT NULL UNIQUE,
    `registration_date` DATE
);

-- Table to represent the playlists created by users
CREATE TABLE `playlists` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(64) NOT NULL,
    `creator_id` INT NOT NULL,
    `creation_date` DATE,
    FOREIGN KEY (`creator_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
);

-- Table to represent the awards won by artists, songs or albums.
CREATE TABLE `awards` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `award_name` VARCHAR(64) NOT NULL,
    `category` ENUM('Artist of the Year', 'Song of the Year', 'Album of the Year') NOT NULL,
    `year` YEAR NOT NULL,
    `artist_id` INT NULL, -- Attribute is initially set to NULL and will only be changed if the award won is for 'Artist of the Year'. If award is won in any other category, this attribute will remain NULL.
    `song_id` INT NULL, -- Attribute is initially set to NULL and will only be changed if the award won is for 'Song of the Year'. If award is won in any other category, this attribute will remain NULL.
    `album_id` INT NULL, -- Attribute is initially set to NULL and will only be changed if the award won is for 'Album of the Year'. If award is won in any other category, this attribute will remain NULL.
    FOREIGN KEY (`artist_id`) REFERENCES `artists`(`id`),
    FOREIGN KEY (`song_id`) REFERENCES `songs`(`id`),
    FOREIGN KEY (`album_id`) REFERENCES `albums`(`id`)
);

-- Association table to facilitate the many-to-many relationship between artists and songs
CREATE TABLE `artists_and_songs_association` (
    `artist_id` INT,
    `song_id` INT,
    PRIMARY KEY (`artist_id`, `song_id`), -- Composite primary key
    FOREIGN KEY (`artist_id`) REFERENCES `artists`(`id`) ON DELETE CASCADE,
    FOREIGN KEY (`song_id`) REFERENCES `songs`(`id`) ON DELETE CASCADE
);

-- Association table to facilitate the many-to-many relationship between artists and albums
CREATE TABLE artists_and_albums_association (
    `artist_id` INT,
    `album_id` INT,
    PRIMARY KEY (`artist_id`, `album_id`), -- Composite primary key
    FOREIGN KEY (`artist_id`) REFERENCES `artists`(`id`) ON DELETE CASCADE,
    FOREIGN KEY (`album_id`) REFERENCES `albums`(`id`) ON DELETE CASCADE
);

-- Association table to facilitate the many-to-many relationship between songs and playlists
CREATE TABLE `songs_and_playlists_association` (
    `song_id` INT,
    `playlist_id` INT,
    PRIMARY KEY (`song_id`, `playlist_id`), -- Composite primary key
    FOREIGN KEY (`song_id`) REFERENCES `songs`(`id`) ON DELETE CASCADE,
    FOREIGN KEY (`playlist_id`) REFERENCES `playlists`(`id`) ON DELETE CASCADE
);


-- Inserting values into the tables

-- Inserting the data for various record labels
INSERT INTO `record_labels` (`name`, `founding_year`, `headquarter_location`) VALUES
('YG Entertainment', 1996, 'Seoul, South Korea'),
('Universal Music Group', 1934, 'Santa Monica, CA'),
('Sony Music Entertainment', 1929, 'New York, NY'),
('Warner Music Group', 1958, 'Los Angeles, CA');

-- Inserting the data for various music artists
INSERT INTO `artists` (`name`, `date_of_birth`, `nationality`, `debut_year`, `type`, `bio`, `record_label_id`) VALUES
('Lisa', '1997-03-27', 'Thai', 2016, 'Dancer,Rapper', 'Main Dancer and Lead Rapper of BLACKPINK. Fierce Maknae of the group', 1),
('Jennie', '1996-01-16', 'Korean', 2016, 'Rapper,Singer,Songwriter', 'Main Rapper and Lead Vocalist of BLACKPINK. Unoffical leader of the group', 1),
('Jisoo', '1995-01-03', 'Korean', 2016, 'Singer,Songwriter', 'Lead Vocalist and Visual of BLACKPINK. Mother of the group.', 1),
('Rosé', '1997-02-11', 'New Zealander and Korean', 2016, 'Singer,Songwriter', 'Main Vocalist and Lead Dancer of BLACKPINK. Golden voice of K-pop', 1),
('Taylor Swift', '1989-12-13', 'American', 2006, 'Singer,Songwriter', 'America''s favourite white girl music popstar', 2),
('Travis Scott', '1991-04-30', 'American', 2013, 'Rapper,Songwriter', 'Fein, Fein, Fein', 3),
('Bruno Mars', '1985-10-08', 'American and Filipino', 2010, 'Singer,Songwriter,Producer', 'No.1 artist on Spotify currently', 4);

-- Inserting the data for various albums
INSERT INTO `albums` (`name`, `release_year`) VALUES
('Born PinK', 2022),
('The Album', 2020),
('1989', 2014),
('Doo-Wops & Hooligans', 2010),
('Ruby', 2025),
('Rosie', 2024);

-- Inserting the respective artist IDs and albums IDs to an association table joining the artists table and the albums table.
INSERT INTO `artists_and_albums_association` (`artist_id`, `album_id`) VALUES
-- Lisa
(1,1),
(1,2),
-- Jennie
(2, 1),
(2, 2),
(2,5),
-- Jisoo
(3, 1),
(3, 2),
-- Rosé
(4, 1),
(4, 2),
(4,6),
-- Taylor Swift
(5,3),
-- Bruno Mars
(7,4);

-- Inserting the data for various songs
INSERT INTO `songs` (`name`, `runtime`, `release_date`, `genre`, `album_id`) VALUES
('Pink Venom', 192, '2022-08-19', 'K-pop,Hip-Hop', 1),
('Shut Down', 177, '2022-09-16', 'K-pop,Hip-Hop,Classical', 1),
('How You Like That', 183, '2020-06-26', 'K-pop,Hip-Hop', 2),
('Ice Cream', 207, '2020-08-28', 'Pop,K-pop', 2),
('Lovesick Girls', 198, '2020-10-02', 'Electro-Pop,K-pop', 2),
('Bad Blood', 211, '2014-10-14', 'Pop', 3),
('Shake It Off', 219, '2014-08-18', 'Pop', 3),
('Just the Way You Are', 222, '2010-07-20', 'Pop,R&B', 4),
('Marry You', 236, '2010-12-14', 'Pop,R&B', 4),
('Talking to the Moon', 244, '2011-04-12', 'R&B,Ballad', 4),
('like JENNIE', 123, '2025-03-07', 'Hip-Hop,Pop', 5),
('with the IE (way up)', 163, '2025-03-07', 'Hip-Hop', 5),
('Filter', 151, '2025-03-07', 'EDM', 5),
('Seoul City', 164, '2025-03-07', 'R&B,Soul', 5),
('Number One Girl', 216, '2024-11-22', 'Ballad', 6),
('Drinks or Coffee', 133, '2024-12-06', 'Pop,R&B', 6),
('Gameboy', 166, '2024-12-06', 'R&B,Soul', 6);

-- Inserting the respective artist IDs and song IDs to an association table joining the artists table and the songs table.
INSERT INTO `artists_and_songs_association` (`artist_id`, `song_id`) VALUES
(1, 1), (2, 1), (3, 1), (4, 1), -- Pink Venom
(1, 2), (2, 2), (3, 2), (4, 2), -- Shut Down
(1, 3), (2, 3), (3, 3), (4, 3), -- How You Like That
(1, 4), (2, 4), (3, 4), (4, 4), -- Ice Cream
(1, 5), (2, 5), (3, 5), (4, 5), -- Lovesick Girls
(5, 6), -- Bad Blood
(5, 7), -- Shake It Off
(7, 8), -- Just the Way You Are
(7, 9), -- Marry You
(7, 10), -- Talking to the Moon
(2, 11), -- like JENNIE
(2, 12), -- with the IE (way up)
(2, 13), -- Filter
(2, 14), -- Seoul City
(4, 15), -- Number One Girl
(4, 16), -- Drinks or Coffee
(4, 17); -- Gameboy

-- Inserting the data for users
INSERT INTO `users` (`username`, `email`, `registration_date`) VALUES
('Akanksha', 'ak47@gmail.com', '2023-08-01'),
('Ashreya', 'ash24@gmail.com', '2023-09-15');

-- Inserting the data for playlists.
INSERT INTO `playlists` (`name`, `creator_id`, `creation_date`) VALUES
('Body Heat', 1, '2023-10-10'),
('Pacific Dreams', 2, '2024-08-24');

-- Inserting the respective song IDs and playlist IDs to an association table joining the songs table and the playlists table.
INSERT INTO `songs_and_playlists_association` (`song_id`, `playlist_id`) VALUES
(5, 1), (8, 1), (10, 1), (13, 1), (14, 1), (16, 1), (17, 1), -- Body Heat playlist songs
(1, 2), (2, 2), (3, 2), (6, 2), (7, 2), (11, 2), (12, 2); -- Pacific Dreams playlist songs

-- Inserting the data for award ceremonies
INSERT INTO `awards` (`award_name`, `category`, `year`, `artist_id`, `song_id`, `album_id`) VALUES
('Grammy Awards', 'Artist of the Year', 2015, 5, NULL, NULL), -- Taylor Swift
('Billboard Music Awards', 'Artist of the Year', 2011, 7, NULL, NULL), -- Bruno Mars
('MTV Video Music Awards', 'Artist of the Year', 2025, 2, NULL, NULL), -- Jennie

('Grammy Awards', 'Song of the Year', 2021, NULL, 3, NULL), -- How You Like That
('Billboard Music Awards', 'Song of the Year', 2011, NULL, 8, NULL), -- Just the Way You Are
('MTV Music Awards', 'Song of the Year', 2023, NULL, 1, NULL), -- Pink Venom

('Grammy Awards', 'Album of the Year', 2015, NULL, NULL, 3), -- 1989
('Billboard Music Awards', 'Album of the Year', 2023, NULL, NULL, 1) -- Born Pink
('MTV Music Awards', 'Album of the Year', 2011, NULL, NULL, 4); -- Doo-Wops & Hooligans


-- Adding indexes to improve query performance and speed up data retrieval on common searches

ALTER TABLE `record_labels` ADD INDEX `idx_record_label_name` (`name`);

ALTER TABLE `artists` ADD INDEX `idx_artist_record_label_id` (`record_label_id`);
ALTER TABLE `artists` ADD INDEX `idx_artist_name` (`name`);
ALTER TABLE `artists` ADD INDEX `idx_artist_nationality` (`nationality`);
ALTER TABLE `artists` ADD INDEX `idx_artist_debut_year` (`debut_year`);

ALTER TABLE `albums` ADD INDEX `idx_album_name` (`name`);
ALTER TABLE `albums` ADD INDEX `idx_album_release_year` (`release_year`);

ALTER TABLE `songs` ADD INDEX `idx_song_album_id` (`album_id`);
ALTER TABLE `songs` ADD INDEX `idx_song_name` (`name`);
ALTER TABLE `songs` ADD INDEX `idx_song_release_date` (`release_date`);
ALTER TABLE `songs` ADD INDEX `idx_song_genre` (`genre`);

ALTER TABLE `users` ADD UNIQUE INDEX `uq_user_username` (`username`);
ALTER TABLE `users` ADD UNIQUE INDEX `uq_user_email` (`email`);

ALTER TABLE `playlists` ADD INDEX `idx_playlist_creator_id` (`creator_id`);
ALTER TABLE `playlists` ADD INDEX `idx_playlist_name` (`name`);

ALTER TABLE `awards` ADD INDEX `idx_award_artist_id` (`artist_id`);
ALTER TABLE `awards` ADD INDEX `idx_award_song_id` (`song_id`);
ALTER TABLE `awards` ADD INDEX `idx_award_album_id` (`album_id`);
ALTER TABLE `awards` ADD INDEX `idx_award_year` (`year`);
ALTER TABLE `awards` ADD INDEX `idx_award_category` (`category`);

ALTER TABLE `artists_and_songs_association` ADD INDEX `idx_asa_song_id` (`song_id`);
ALTER TABLE `artists_and_albums_association` ADD INDEX `idx_aaa_album_id` (`album_id`);
ALTER TABLE `songs_and_playlists_association` ADD INDEX `idx_spa_playlist_id` (`playlist_id`);
