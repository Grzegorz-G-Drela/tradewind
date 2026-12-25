SELECT date_trunc('hour', timestamp) AS hour, count(*) AS count_per_hour, AVG(speed)
	FROM vessel_positions
	WHERE timestamp >= '2026-12-23' AND timestamp < '2026-12-24'
	GROUP BY hour
	ORDER BY hour;
