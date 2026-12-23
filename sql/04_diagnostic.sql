-- TW-75 diagnostic, 14 Dec 2026
SELECT COUNT(v.id) FROM vessels v;

SELECT v.id, v.name, COUNT(vp.id) AS positions_saved
FROM vessels v JOIN vessel_positions vp ON v.id = vp.vessel_id
GROUP BY v.id, v.name ORDER BY COUNT(vp.id) DESC LIMIT 10;

SELECT flag, COUNT(id) FROM vessels GROUP BY flag ORDER BY COUNT(id) DESC LIMIT 10;

SELECT COUNT(*) AS missing_type FROM vessels WHERE vessel_type IS NULL;

SELECT DATE(timestamp) AS day, COUNT(*) AS per_day
FROM vessel_positions WHERE timestamp >= '2026-11-30'
GROUP BY DATE(timestamp) ORDER BY DATE(timestamp) DESC;

SELECT vessel_id, MAX(timestamp) AS last_position
FROM vessel_positions GROUP BY vessel_id ORDER BY MAX(timestamp) ASC LIMIT 10;

SELECT v.name AS vessel, p.name AS port, pc.arrived_at
FROM port_calls pc JOIN vessels v ON pc.vessel_id = v.id JOIN ports p ON pc.port_id = p.id
ORDER BY pc.arrived_at DESC LIMIT 10;

SELECT COUNT(*) FROM vessels v LEFT JOIN port_calls pc ON v.id = pc.vessel_id WHERE pc.id IS NULL;