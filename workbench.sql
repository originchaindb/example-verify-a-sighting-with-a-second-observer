-- Verify a sighting with a second observer
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.sightings (id TEXT PRIMARY KEY, bird TEXT, observer TEXT);

INSERT INTO unishop.sightings VALUES ('A', 'Crane', 'Nila'), ('B', 'Crane', 'Kai'), ('C', 'Owl', 'Nila'), ('D', 'Owl', 'Nila');

SELECT bird, COUNT(*) AS reports
FROM unishop.sightings
GROUP BY bird
ORDER BY bird;

SELECT bird, COUNT(DISTINCT observer) AS people
FROM unishop.sightings
GROUP BY bird
ORDER BY bird;
