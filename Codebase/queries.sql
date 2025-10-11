-- Finding all artists in the database and their respective record labels
SELECT A.name AS `artist_name`, R.name AS `record_label_name`, A.nationality
FROM `artists` AS `A`
JOIN `record_labels` AS `R`
ON A.record_label_id = R.id;

-- Finding all songs by a specific artist in the database
SELECT S.name AS `song_title`, S.runtime, S.release_date
FROM `artists` AS `A`
JOIN `artists_and_songs_association` AS `ASA`
ON A.id = ASA.artist_id
JOIN `songs` AS `S`
ON ASA.song_id = S.id
WHERE A.name = 'Jennie';

-- Finding all albums by a specific artist in the database
SELECT A.name AS `album_name`, A.release_year
FROM `artists` AS `AR`
JOIN `artists_and_albums_association` AS `AAA`
ON AR.id = AAA.artist_id
JOIN `albums` AS `A`
ON AAA.album_id = A.id
WHERE AR.name = 'Lisa';

-- Finding all songs in a specific album
SELECT S.name AS `song_title`, S.runtime
FROM `songs` AS `S`
JOIN `albums` AS `A`
ON S.album_id = A.id
WHERE A.name = 'The Album';

-- Finding all songs in a specific user's playlist
SELECT S.name AS `song_title`, S.runtime
FROM `users` AS `U`
JOIN `playlists` AS `P`
ON U.id = P.creator_id
JOIN `songs_and_playlists_association` AS `SPA`
ON P.id = SPA.playlist_id
JOIN `songs` AS `S`
ON SPA.song_id = S.id
WHERE U.username = 'Akanksha'
AND P.name = 'Body Heat';

-- Finding all artists signed to a specific record label
SELECT name, `debut_year`
FROM `artists`
WHERE `record_label_id` = (
    SELECT `id`
    FROM `record_labels`
    WHERE name = 'YG Entertainment'
);

-- Finding all songs of a particular genre
SELECT `name`, `runtime`, `release_date`
FROM `songs`
WHERE `FIND_IN_SET`('R&B', `genre`) > 0;

-- Finding the playlist name, the user who created it, the songs in that playlist, the artists who made those songs, and the album they were a part of (if any).
SELECT P.name AS `PlaylistName`, U.username AS `PlaylistCreator`, S.name AS `SongName`,
    GROUP_CONCAT(A.name SEPARATOR ', ') AS `ArtistNames`, -- Using GROUP_CONCAT to to combine multiple values from the name column of table 'A' into a single string that will be separated by a comma and a space. (For situations where there are multiple artists per song)
    COALESCE(AL.name, 'N/A') AS `AlbumName` -- If AL.name is not NULL, the function returns its respective value. If AL.name is NULL, it returns the string 'N/A' instead. (If a song is not part of an album, e.g., standalone single)
FROM `playlists` AS `P`
JOIN `users` AS `U` ON P.creator_id = U.id
JOIN `songs_and_playlists_association` AS `SPA` ON P.id = SPA.playlist_id
JOIN `songs` AS `S` ON SPA.song_id = S.id
LEFT JOIN`albums` AS `AL` ON S.album_id = AL.id -- Using LEFT JOIN to include songs that might not be part of an album
JOIN `artists_and_songs_association` AS `ASA` ON S.id = ASA.song_id
JOIN `artists` AS `A` ON ASA.artist_id = A.id
GROUP BY P.id, P.name, U.username, S.id, S.name, AL.name
ORDER BY P.name, S.name;

-- Finding the average song runtime for each playlist
SELECT P.name AS `PlaylistName`, AVG(S.runtime) AS `AverageSongRuntimeSeconds` -- Calculate the average runtime
FROM `playlists` AS `P`
JOIN `songs_and_playlists_association` AS `SPA` ON P.id = SPA.playlist_id
JOIN `songs` AS `S` ON SPA.song_id = S.id
GROUP BY P.id, P.name -- Group by playlist to get average for each
ORDER BY P.name;


-- Adding a new record label
INSERT INTO `record_labels` (`name`, `founding_year`, `headquarter_location`) VALUES
('JYP Entertainment', 1997, 'Seoul, South Korea'),
('ODD ATELIER', 2023, 'Seoul, South Korea');

-- Adding new artists and linking them to their respective record labels.
INSERT INTO `artists` (`name`, `date_of_birth`, `nationality`, `debut_year`, `type`, `bio`, `record_label_id`)
VALUES ('Yeji', '2000-05-26', 'South Korea', 2019, 'Singer', 'Leader, Main Dancer and Lead Vocalist of Itzy', (
    SELECT `id`
    FROM `record_labels`
    WHERE name = 'JYP Entertainment'
));
INSERT INTO `artists` (`name`, `date_of_birth`, `nationality`, `debut_year`, `type`, `bio`, `record_label_id`)
VALUES ('Ryujin', '2001-04-17', 'South Korea', 2019, 'Rapper,Singer', 'Main Rapper, Lead Dancer and Centre of Itzy', (
    SELECT `id`
    FROM `record_labels`
    WHERE name = 'JYP Entertainment'
));
INSERT INTO `artists` (`name`, `date_of_birth`, `nationality`, `debut_year`, `type`, `bio`, `record_label_id`)
VALUES ('Chaeryoung', '2001-06-05', 'South Korea', 2019, 'Singer', 'Main Dancer, Sub-Vocalist and Sub-Rapper of Itzy', (
    SELECT `id`
    FROM `record_labels`
    WHERE name = 'JYP Entertainment'
));
INSERT INTO `artists` (`name`, `date_of_birth`, `nationality`, `debut_year`, `type`, `bio`, `record_label_id`)
VALUES ('Yuna', '2003-12-09', 'South Korea', 2019, 'Rapper,Singer', 'Lead Rapper, Lead Dancer and Visual of Itzy. Maknae of group as well.', (
    SELECT `id`
    FROM `record_labels`
    WHERE name = 'JYP Entertainment'
));
INSERT INTO `artists` (`name`, `date_of_birth`, `nationality`, `debut_year`, `type`, `bio`, `record_label_id`)
VALUES ('Lia', '2000-07-21', 'South Korea', 2019, 'Singer', 'Main Vocalist of Itzy', (
    SELECT `id`
    FROM `record_labels`
    WHERE name = 'JYP Entertainment'
));

-- Adding a new song to an existing album
INSERT INTO `songs` (`name`, `runtime`, `release_date`, `genre`, `album_id`)
VALUES ('Pretty Savage', 199, '2020-10-02', 'Hip-Hop,K-pop,Trap', (
    SELECT `id`
    FROM `albums`
    WHERE name = 'The Album'
));

-- Adding a new song as a standalone single (album_id is NULL)
INSERT INTO `songs` (`name`, `runtime`, `release_date`, `genre`, `album_id`)
VALUES ('The Girls', 162, '2023-08-23', 'K-pop,EDM', NULL);

-- Adding a new user
INSERT INTO `users` (`username`, `email`, `registration_date`)
VALUES ('Gunbir', 'gw101@gmail.com', '2025-08-01');

-- Creating a new playlist
INSERT INTO `playlists` (`name`, `creator_id`, `creation_date`)
VALUES ('Vexelstrom', (
    SELECT `id`
    FROM `users`
    WHERE `username` = 'Gunbir'
), '2025-08-05');

-- Adding a song to the newly created playlist via the song-playlist association table.
INSERT INTO `songs_and_playlists_association` (`song_id`, `playlist_id`)
VALUES ((
    SELECT `id`
    FROM `songs`
    WHERE `name` = 'Seoul City'
), (
    SELECT `id`
    FROM `playlists`
    WHERE `name` = 'Vexelstrom'
));


-- Changing an artist's record label.
UPDATE `artists`
SET `record_label_id` = (
    SELECT `id`
    FROM `record_labels`
    WHERE `name` = 'ODD ATELIER'
)
WHERE name = 'Jennie';

-- Renaming a user's playlist
UPDATE `playlists`
SET `name` = 'Midnight Odyssey'
WHERE `creator_id` = (
    SELECT `id`
    FROM `users`
    WHERE `username` = 'Gunbir'
)
AND `name` = 'Vexelstrom';


-- Removing a song from a playlist
DELETE FROM `songs_and_playlists_association`
WHERE `song_id` = (
    SELECT `id`
    FROM `songs`
    WHERE name = 'Talking to the Moon'
)
AND `playlist_id` = (
    SELECT `id`
    FROM `playlists`
    WHERE name = 'Body Heat'
);

-- Deleting an entire album. Due to the `ON DELETE CASCADE` constraint on the `songs` table, all songs in this album will also be deleted.
DELETE FROM `albums`
WHERE name = 'Rosie';

-- Deleting a user. Due to `ON DELETE CASCADE` constraint on the `playlists` table, all of this user's playlists will also be deleted.
DELETE FROM `users`
WHERE `username` = 'Ashreya';
