USE movie_db;

SELECT * FROM denormalized;

SET GLOBAL local_infile = 1;

SHOW VARIABLES LIKE 'local_infile';

SELECT * FROM denormalized;

SELECT DISTINCT movie_id, title, ranking,
       rating, year, votes, duration, oscars, budget
FROM denormalized;

INSERT INTO movies
SELECT DISTINCT movie_id, title, ranking,
       rating, year, votes, duration, oscars, budget
FROM denormalized;