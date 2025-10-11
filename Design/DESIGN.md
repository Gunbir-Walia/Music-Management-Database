# Design Document

By Gunbir Walia

Video overview: [CS50 SQL Final Project Submission - Music Management Database (Youtube Video)](https://youtu.be/AzVrVhc8QgA)


## Scope

The primary purpose of this database is to serve as a structured repository for information pertaining to the music industry, specifically focusing on artists, their musical works, the entities that publish them, and user engagement through playlists. It aims to provide a foundational data model for applications that need to query and manage music-related content. It's structure has been optimized for scalability and organized data storage, akin to the kind of databases you would find in the backend of music streaming platforms like Spotify or Apple Music.

Within the scope of this database, are the following entities and their attributes:

* Record Labels: Organizations responsible for producing and distributing music.
* Artists: Individuals involved in the creation of music, such as singers, rappers, songwriters, and producers.
* Albums: Collections of songs released by artists.
* Songs: Individual musical tracks, which may or may not belong to an album.
* Users: Individuals who interact with the database, primarily by creating playlists.
* Playlists: User-curated collections of songs.
* Awards: Recognitions received by artists, songs, or albums within the music industry.

Entities and concepts explicitly outside the scope of this database include:

* Real-time music streaming or playback data.
* Detailed user interaction metrics beyond playlist creation (e.g., song play counts, likes, comments, shares).
* Detailed financial transactions or sales data for music.
* Concert, tour, or event information.


## Functional Requirements

A user of an application built on this database should be able to perform the following core functions:

* Retrieve Information - Users should be able to query and retrieve detailed information about artists, albums, songs, and record labels. This includes searching by name, genre, release year, nationality, and other relevant attributes.
* Explore Relationships - Users should be able to see which artists belong to which record labels, which songs are on which albums, and which artists contributed to specific songs or albums.
* Manage Playlists - Users should be able to create new playlists, add songs to existing playlists, and remove songs from playlists. They should also be able to view all songs within a specific playlist.
* Track Awards - The database should allow for the recording and retrieval of music awards, linking them to the specific artist, song, or album that won.
* Data Integrity - The database must enforce referential integrity, ensuring that relationships between entities remain consistent (e.g., a song cannot be linked to a non-existent album).

Beyond the scope of what a user should be able to do with this database are:

* User Authentication System - While user IDs are present, the database schema itself does not include mechanisms for password hashing, session management, or complex access control beyond basic foreign key relationships.
* Real-time Collaboration - There are no features for real-time collaborative playlist editing or concurrent data modification beyond standard database concurrency control.
* Advanced Analytics - The database does not support complex analytical queries for market trends, audience demographics, or sophisticated recommendation algorithms.


## Representation

### Entities

The database includes the following entities:

#### Record Labels

The `record_labels` table includes:

* `id`, which specifies the unique ID for the record label as an `INT`. This column thus has the `PRIMARY KEY` constraint applied, and `AUTO_INCREMENT` ensures automatic unique ID generation.
* `name`, which specifies the record label's name as `VARCHAR(64)`. This column has the `NOT NULL` constraint applied, as a record label must have a name.
* `founding_year`, which specifies the year the record label was founded as `YEAR`. This column has the `NOT NULL` constraint applied.
* `headquarter_location`, which specifies the geographical location of the record label's headquarters as `VARCHAR(64)`. This column has the `NOT NULL` constraint applied.


#### Artists

The `artists` table includes:

* `id`, which specifies the unique ID for the artist as an `INT`. This column thus has the `PRIMARY KEY` constraint applied, and `AUTO_INCREMENT` ensures automatic unique ID generation.
* `name`, which specifies the artist's name as `VARCHAR(64)`.`VARCHAR` is chosen for its flexibility with name lengths. This column has the `NOT NULL` constraint applied, as an artist must have a name.
* `date_of_birth`, which specifies the artist's birth date as `DATE`. This column is `NULLable` as birth dates may not always be known or publicly available.
* `nationality`, which specifies the artist's nationality as `VARCHAR(32)`. This column is also `NULLable`.
* `debut_year`, which specifies the year the artist debuted as `YEAR`. This column has the `NOT NULL` constraint applied, as a debut year is a fundamental attribute for an artist.
* `type`, which specifies the artist's roles (e.g., 'Singer', 'Rapper', etc) as a `SET`. `SET` is chosen to allow an artist to have multiple predefined roles simultaneously. This column is `NULLable`.
* `bio`, which contains a short biography of the artist as `TEXT`. TEXT is used to accommodate potentially long strings of biographical information. This column is once again `NULLable`.
* `record_label_id`, which is the ID of the record label the artist is signed to as an `INT`. This column has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `record_labels` table. The `ON DELETE CASCADE` action ensures that if a record label is deleted, all associated artists are also removed, maintaining referential integrity and data consistency. This column has the `NOT NULL` constraint applied, as every artist is considered to be associated with a record label.


#### Albums

The `albums` table includes:

* `id`, which specifies the unique ID for the album as an `INT`. This column thus has the `PRIMARY KEY` constraint applied, and `AUTO_INCREMENT` ensures automatic unique ID generation.
* `name`, which specifies the album's title as `VARCHAR(64)`. `VARCHAR` is chosen for its flexibility with varying album title lengths. This column has the `NOT NULL` constraint applied, as an album must have a name.
* `release_year`, which specifies the year the album was released as `YEAR`. This column has the `NOT NULL` constraint applied, as a release year is a fundamental attribute for an album.


#### Songs

The `songs` table includes:

* `id`, which specifies the unique ID for the song as an `INT`. This column thus has the `PRIMARY KEY` constraint applied, and `AUTO_INCREMENT` ensures automatic unique ID generation.
* `name`, which specifies the song's title as `VARCHAR(64)`. `VARCHAR` is chosen for its flexibility with varying song title lengths. This column has the `NOT NULL` constraint applied, as a song must have a name.
* `runtime`, which specifies the song's duration in seconds as an `INT`. `INT` is an efficient type for storing numerical durations. This column has the `NOT NULL` constraint applied, as a song must have a defined runtime.
* `release_date`, which specifies the exact date the song was released as `DATE`. This column has the `NOT NULL` constraint applied, as a song must have a release date.
* `genre`, which specifies the song's genre(s) as a `SET`. `SET` is chosen to allow a song to be categorized under multiple predefined genres. This column has the `NOT NULL` constraint applied, as every song is expected to have at least one genre.
* `album_id`, which is the ID of the album the song belongs to as an `INT`. This column has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `albums` table. The `ON DELETE CASCADE` action ensures that if an album is deleted, all its associated songs are also removed, maintaining referential integrity and data consistency. This column is `NULLable` to accommodate for any songs that were released as standalone singles, and are not part of any album.


#### Users

The `users` table includes:

* `id`, which specifies the unique ID for the user as an `INT`. This column thus has the `PRIMARY KEY` constraint applied, and `AUTO_INCREMENT` ensures automatic unique ID generation.
* `username`, which specifies the user's username as `VARCHAR(32)`. This column has the `NOT NULL` constraint applied, and a `UNIQUE` index constraint ensures that no two users can have the same username.
* `email`, which specifies the user's email address as `VARCHAR(128)`. `VARCHAR` is suitable for email addresses. This column has the `NOT NULL` constraint applied, and a `UNIQUE` index constraint ensures that no two users can register with the same email address.
* `registration_date`, which specifies the date the user registered as `DATE`. This column is `NULLable`.


#### Playlists

The `playlists` table includes:

* `id`, which specifies the unique ID for the playlist as an `INT`. This column thus has the `PRIMARY KEY` constraint applied, and `AUTO_INCREMENT` ensures automatic unique ID generation.
* `name`, which specifies the playlist's title as `VARCHAR(64)`. `VARCHAR` is chosen for its flexibility with varying playlist title lengths. This column has the `NOT NULL` constraint applied, as a playlist must have a name.
* `creator_id`, which is the ID of the user who created the playlist as an `INT`. This column has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `users` table. The `ON DELETE CASCADE` action ensures that if a user is deleted, all their created playlists are also removed. This column has the `NOT NULL` constraint applied, as every playlist must have a creator.
* `creation_date`, which specifies the date the playlist was created as `DATE`. This column is `NULLable`.


#### Awards

The `awards` table includes:

* `id`, which specifies the unique ID for the award as an `INT`. This column thus has the `PRIMARY KEY` constraint applied, and `AUTO_INCREMENT` ensures automatic unique ID generation.
* `award_name`, which specifies the name of the award as `VARCHAR(64)`. `VARCHAR` is chosen for its flexibility with varying award name lengths. This column has the `NOT NULL` constraint applied, as an award must have a name.
* `category`, which specifies the category of the award (e.g., 'Artist of the Year', 'Song of the Year' or 'Album of the Year) as an `ENUM`. `ENUM` is chosen to enforce a strict, single choice from a predefined list of award categories, ensuring data consistency. This column has the `NOT NULL` constraint applied.
* `year`, which specifies the year the award was given as `YEAR`. `YEAR` is used as only the year is relevant for award recognition. This column has the `NOT NULL` constraint applied.
* `artist_id`, which is the ID of the artist who won the award (if applicable) as an `INT`. This column has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `artists` table. This column is `NULLable` because an award may not be for an artist (e.g., it could be for a song or an album).
* `song_id`, which is the ID of the song that won the award (if applicable) as an `INT`. This column has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `songs` table. This column is `NULLable` because an award may not be for a song (e.g., it could be for an artist or an album).
* `album_id`, which is the ID of the album that won the award (if applicable) as an `INT`. This column has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `albums` table. This column is `NULLable` because an award may not be for an album (e.g., it  could be for an artist or a song).


#### Artists and Songs Association

The `artists_and_songs_association` table is an association table that facilitates the many-to-many relationship that exists between the between `artists` table and the `songs` table. It includes:

* `artist_id`, which is the ID of the artist involved in the song as an `INT`. This column has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `artists` table. The `ON DELETE CASCADE` action ensures that if an artist is deleted, their associations with songs are also removed, helping maintain referential integrity and preventing orphaned records.
* `song_id`, which is the ID of the song involved with the artist as an `INT`. This column also has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `songs` table. The `ON DELETE CASCADE` action ensures that if a song is deleted, its associations with artists are also removed, helping maintain referential integrity and preventing orphaned records.
* `PRIMARY KEY (artist_id, song_id)`, which is a composite primary key ensuring that each artist-song association is unique and recorded only once. This prevents duplicate entries for the same artist and song combination.


#### Artists and Albums Association

The `artists_and_albums_association` table is an association table that facilitates the many-to-many relationship that exists between the `artists` table and the `albums` table. It includes:

* `artist_id`, which is the ID of the artist involved in the album as an `INT`. This column has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `artists` table. The `ON DELETE CASCADE` action ensures that if an artist is deleted, their associations with albums are also removed, helping maintain referential integrity and preventing orphaned records.
* `album_id`, which is the ID of the album involved with the artist as an `INT`. This column has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `albums` table. The `ON DELETE CASCADE` action ensures that if an album is deleted, their associations with artists are also removed, helping maintain referential integrity and preventing orphaned records.
* `PRIMARY KEY (artist_id, album_id)`, which is a composite primary key ensuring that each artist-album association is unique and recorded only once. This prevents duplicate entries for the same artist and album combination.


#### Songs and Playlists Association

The `songs_and_playlists_association` table is an association table that facilitates the many-to-many relationship that exists between the `songs` table and the `playlists` table. It includes:

* `song_id`, which is the ID of the song included in the playlist as an `INT`. This column has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `songs` table. The `ON DELETE CASCADE` action ensures that if a song is deleted, its presence in playlists is also removed, helping maintain referential integrity and preventing orphaned records.
* `playlist_id`, which is the ID of the playlist containing the song as an `INT`. This column has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `playlists` table. The `ON DELETE CASCADE` action ensures that if a playlist is deleted, their associations with songs are also removed, helping maintain referential integrity and preventing orphaned records.
* `PRIMARY KEY (song_id, playlist_id)`, which is a composite primary key ensuring that each song-playlist association is unique and recorded only once. This prevents duplicate entries for the same song and playlist combination.


### Relationships

The entity relationship (ER) diagram below describes the relationships among the various entities in the database.

![ER Diagram](ERD.drawio.png)

As depicted in the diagram, the database schema defines the following relationships between entities:

1) Record Labels to Artists (One-to-Many relationship):
    * A record label can sign many artists.
    * An artist must be signed to exactly one record label.
    * Optional from the record label's side, mandatory from the artist's side

2) Artists to Albums (Many-to-Many relationship via the artists_and_albums_association table):
    * An artist can contribute to many albums.
    * An album can feature many artists (e.g., collaborations, groups/bands).
    * Optional from both the artist's and the album's side to the association table between them.

3) Albums to Songs (One-to-Many relationship):
    * An album can contain many songs.
    * A song may or may not belong to an album (it can be a standalone single).
    * Optional from both the album's side and from the song's side.

4) Artists to Songs (Many-to-Many relationship via artists_and_songs_association table):
    * An artist can perform/create many songs.
    * A song can have many artists (e.g., bands, group songs, subunits).
    * Optional from both the artist's and the song's side to the association table between them.

5) Users to Playlists (One-to-Many):
    * A user can create many playlists.
    * A playlist must be created by exactly one user.
    * Optional from the user's side, mandatory from playlist's side.

6) Songs to Playlists (Many-to-Many relationship via songs_and_playlists_association table):
    * A song can be included in many playlists.
    * A playlist can contain many songs.
    * Optional from both the song's and the playlist's side to the association table between them.

7) Awards to Artists, Songs, and Albums (Conditional One-to-Optional One):
    * An award record optionally links to one artist, optionally links to one song, and optionally links to one album.
    * Critically, based on the category attribute, an award record will only populate one of these foreign keys, with the others remaining NULL.
    * Conversely, an artist, song, or album optionally participates in the awards relationship (i.e., they may or may not have won a specific award of that type).
    * Optional one to optional one for each of the three relationships from awards to artist, song, and album.


## Optimizations

Several optimizations have been implemented primarily through the strategic use of indexes to improve query performance, especially in a read-heavy environment.

1) Primary Keys: All primary key columns are inherently indexed, which is crucial for efficient row lookup and for the integrity of foreign key constraints.

2) Foreign Keys: To accelerate JOIN operations and enforce referential integrity efficiently, indexes were explicitly added to all foreign key columns. This includes:
    * `idx_artist_record_label_id` on `artists.record_label_id`.
    * `idx_song_album_id` on `songs.album_id`.
    * `idx_playlist_creator_id` on `playlists.creator_id`.
    * `idx_award_artist_id`, `idx_award_song_id`, `idx_award_album_id` on the conditional foreign keys in awards.
    * `idx_asa_song_id` on `artists_and_songs_association.song_id`.
    * `idx_aaa_album_id` on `artists_and_albums_association.album_id`.
    * `idx_spa_playlist_id` on `songs_and_playlists_association.playlist_id`

3) Unique Constraints: Unique indexes were added to enforce data integrity on user-identifying attributes, ensuring that uq_user_username and uq_user_email are unique across all user records.

These indexes allow the database to quickly locate relevant data without performing full table scans, which is a critical optimization for performance. The trade-off is a minor increase in data insertion and update overhead, which is acceptable for a system that is expected to have a higher ratio of read operations to write operations.

## Limitations

Despite its comprehensive design, this database has several limitations:

* Scalability - The current schema is designed for a single-server, monolithic database. It does not natively support advanced scalability techniques like database sharding or partitioning for distributing data across multiple machines. As the number of artists, songs, or users grows into the millions, this design would face performance bottlenecks, requiring a significant architectural overhaul to handle a massive scale.
* Limited Granularity for Artist Roles - The artists.type field, while useful for simple categorization, does not allow for nuanced roles (e.g., distinguishing between a primary artist and a featured artist on a song). A more complex design might involve a song_artist_roles table.
* Song Versioning - The database does not inherently support different versions of songs or albums (e.g., a remastered album vs the original album, a live performance recorded version of a song vs the studio recorded version). Each of these versions would need to be treated as a distinct record.
* User Interaction/Social features - The users and playlists tables represent basic user activity. There's no mechanism to natively share playlists, follow certain artists, track listening habits or offer users recommendations.

