SELECT (SELECT COUNT(*) FROM events) -
(SELECT COUNT(*) FROM (SELECT DISTINCT * FROM events)) AS duplicate_rows;
