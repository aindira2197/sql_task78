SELECT 
    id,
    x,
    y,
    z,
    (PERCENT_RANK() OVER (ORDER BY x) + PERCENT_RANK() OVER (ORDER BY y) + PERCENT_RANK() OVER (ORDER BY z)) / 3 AS percentile_avg
FROM 
    table_name
WHERE 
    x > (SELECT PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY x) FROM table_name) 
    AND x < (SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY x) FROM table_name)
    AND y > (SELECT PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY y) FROM table_name) 
    AND y < (SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY y) FROM table_name)
    AND z > (SELECT PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY z) FROM table_name) 
    AND z < (SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY z) FROM table_name)
ORDER BY 
    percentile_avg DESC
LIMIT 
    10;

CREATE TABLE table_name (
    id INT PRIMARY KEY,
    x DECIMAL(10,2),
    y DECIMAL(10,2),
    z DECIMAL(10,2)
);

INSERT INTO table_name (id, x, y, z) 
VALUES 
(1, 10.5, 20.3, 15.2),
(2, 15.1, 30.7, 25.8),
(3, 18.2, 22.1, 18.5),
(4, 12.9, 28.5, 21.1),
(5, 11.7, 24.9, 19.3),
(6, 16.3, 29.1, 23.4),
(7, 14.5, 27.3, 20.7),
(8, 17.8, 31.9, 26.2),
(9, 13.4, 25.5, 22.1),
(10, 19.1, 32.7, 27.5);

SELECT 
    id,
    x,
    y,
    z,
    (PERCENT_RANK() OVER (ORDER BY x) + PERCENT_RANK() OVER (ORDER BY y) + PERCENT_RANK() OVER (ORDER BY z)) / 3 AS percentile_avg
FROM 
    table_name
WHERE 
    x < (SELECT PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY x) FROM table_name) 
    OR x > (SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY x) FROM table_name)
    OR y < (SELECT PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY y) FROM table_name) 
    OR y > (SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY y) FROM table_name)
    OR z < (SELECT PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY z) FROM table_name) 
    OR z > (SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY z) FROM table_name)
ORDER BY 
    percentile_avg DESC
LIMIT 
    10;

CREATE INDEX idx_x ON table_name (x);
CREATE INDEX idx_y ON table_name (y);
CREATE INDEX idx_z ON table_name (z);

SELECT 
    id,
    x,
    y,
    z,
    PERCENT_RANK() OVER (ORDER BY x) AS percentile_x,
    PERCENT_RANK() OVER (ORDER BY y) AS percentile_y,
    PERCENT_RANK() OVER (ORDER BY z) AS percentile_z
FROM 
    table_name
WHERE 
    x > (SELECT PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY x) FROM table_name) 
    AND x < (SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY x) FROM table_name)
    AND y > (SELECT PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY y) FROM table_name) 
    AND y < (SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY y) FROM table_name)
    AND z > (SELECT PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY z) FROM table_name) 
    AND z < (SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY z) FROM table_name)
ORDER BY 
    percentile_x DESC,
    percentile_y DESC,
    percentile_z DESC
LIMIT 
    10;

SELECT 
    id,
    x,
    y,
    z,
    (PERCENT_RANK() OVER (ORDER BY x) + PERCENT_RANK() OVER (ORDER BY y) + PERCENT_RANK() OVER (ORDER BY z)) / 3 AS percentile_avg
FROM 
    table_name
WHERE 
    x > (SELECT PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY x) FROM table_name) 
    AND x < (SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY x) FROM table_name)
    AND y > (SELECT PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY y) FROM table_name) 
    AND y < (SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY y) FROM table_name)
    AND z > (SELECT PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY z) FROM table_name) 
    AND z < (SELECT PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY z) FROM table_name)
ORDER BY 
    percentile_avg DESC
LIMIT 
    10;