CREATE TABLE users
(
    user_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE songs
(
    song_id INT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    artist VARCHAR(100) NOT NULL,
    genre VARCHAR(50) NOT NULL
);

CREATE TABLE listens
(
    user_id INT NOT NULL,
    song_id INT NOT NULL,
    listen_timestamp TIMESTAMP NOT NULL,
    seconds_listened INT NOT NULL,
    PRIMARY KEY (user_id, song_id, listen_timestamp),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (song_id) REFERENCES songs(song_id)
); 


-- Find the top 5 most played songs
SELECT s.title, s.artist, COUNT(l.song_id) AS play_count 
FROM listens l
JOIN songs s ON l.song_id = s.song_id
GROUP BY s.song_id, s.title, s.artist
ORDER BY play_count DESC;

-- Find the total listening time of a user per year
SELECT u.name, EXTRACT(YEAR FROM l.listen_timestamp) AS year, SUM(l.seconds_listened) AS total_listening_time
FROM listens l
JOIN users u ON l.user_id = u.user_id
GROUP BY u.user_id, u.name, EXTRACT(YEAR FROM l.listen_timestamp);

-- Find the most popular genre based on total listening time
SELECT s.genre, SUM(l.seconds_listened) AS total_listening_time
FROM listens l
JOIN songs s ON l.song_id = s.song_id
GROUP BY s.genre
ORDER BY total_listening_time DESC;

