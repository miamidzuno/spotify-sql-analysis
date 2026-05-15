
----------------------------------------------------------------------------------------
-- 1. TOP 10 MOST STREAMED SONGS --
---------------------------------------------------------------------------------------- 

SELECT track_name AS `track name`,
`artist(s)_name` AS `artist's name`,
 streams
FROM `spotify-2023`
ORDER BY streams DESC
LIMIT 10;

----------------------------------------------------------------------------------------
-- 2. WHICH ARTISTS DOMINATED IN 2023 --
----------------------------------------------------------------------------------------

SELECT `artist(s)_name` AS `artist's name`, 
       SUM(streams) AS `total streams`
FROM `spotify-2023`
GROUP BY `artist(s)_name`
ORDER BY `total streams` DESC
LIMIT 5;

----------------------------------------------------------------------------------------
-- 3. WHAT BPM AND ENERGY LEVEL DO THE MOST POPULAR SONGS HAVE --
----------------------------------------------------------------------------------------

SELECT track_name AS `track name`, 
	   `artist(s)_name` AS `artist's name`, 
       streams,
       bpm,
       `energy_%` AS energy
FROM `spotify-2023`
ORDER BY streams DESC
LIMIT 10;

----------------------------------------------------------------------------------------
-- 4. WHICH MONTH HAD THE MOST RELEASES --
----------------------------------------------------------------------------------------

SELECT released_month AS `released month`,
       COUNT(*) AS `total releases`
FROM `spotify-2023`
GROUP BY released_month
ORDER BY `total releases` DESC;

----------------------------------------------------------------------------------------
-- 5. DO DANCEBLE SONGS GET MORE STREAMS --
----------------------------------------------------------------------------------------

SELECT 
    CASE 
        WHEN `danceability_%` >= 75 THEN 'High danceability'
        WHEN `danceability_%` >= 50 THEN 'Medium danceability'
        ELSE 'Low danceability'
    END AS `danceability level`,
    COUNT(*) as `total songs`,
    ROUND(AVG(streams), 0) as `avg streams`
FROM `spotify-2023`
GROUP BY `danceability level`
ORDER BY `avg streams` DESC;