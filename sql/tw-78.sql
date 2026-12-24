select min(timestamp), max(timestamp), avg(speed)
from vessel_positions
where timestamp >= '2026-12-23' and timestamp < '2026-12-24';
