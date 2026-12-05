-- SQLite. Change budget and min_transport in settings to audit another policy.
-- The fictional input rows mirror the data in index.html.
WITH RECURSIVE
settings(budget, min_transport) AS (VALUES (600, 0)),
actions(id, school, cost, clear, rain, conflict, transport) AS (
  VALUES (1,'Brookline',250,11,25,13,1),
         (2,'Cedar Ridge',100,18,3,8,0),
         (3,'East Mill',225,9,19,11,1),
         (4,'Fairview',125,20,4,13,0),
         (5,'Granite Hills',175,19,10,16,0),
         (6,'Juniper Creek',125,6,13,8,1),
         (7,'Lakewood',150,18,6,19,0),
         (8,'North Pines',75,13,2,5,0),
         (9,'Oak Crossing',175,7,14,12,1),
         (10,'West Hollow',100,15,3,7,0)
),
choices(take_action) AS (VALUES (0), (1)),
plans(step, mask, funded_schools, cost, clear, rain, conflict, transport) AS (
  VALUES (0,0,'',0,76,43,55,0)
  UNION ALL
  SELECT a.id,
         p.mask + c.take_action * (1 << (a.id - 1)),
         p.funded_schools || CASE WHEN c.take_action = 1 THEN a.school || ', ' ELSE '' END,
         p.cost + c.take_action * a.cost,
         p.clear + c.take_action * a.clear,
         p.rain + c.take_action * a.rain,
         p.conflict + c.take_action * a.conflict,
         p.transport + c.take_action * a.transport
  FROM plans p
  JOIN actions a ON a.id = p.step + 1
  CROSS JOIN choices c
  CROSS JOIN settings s
  WHERE p.cost + c.take_action * a.cost <= s.budget
),
scores AS (
  SELECT *, 55 * clear + 30 * rain + 15 * conflict AS expected_x100,
         MIN(clear, rain, conflict) AS worst
  FROM plans CROSS JOIN settings
  WHERE step = (SELECT MAX(id) FROM actions) AND transport >= min_transport
),
ranked AS (
  SELECT *, ROW_NUMBER() OVER (ORDER BY expected_x100 DESC,worst DESC,cost,mask) AS expected_rank,
         ROW_NUMBER() OVER (ORDER BY worst DESC,expected_x100 DESC,cost,mask) AS worst_rank
  FROM scores
)
SELECT 'Expected turnout' AS goal, RTRIM(funded_schools, ', ') AS funded_schools,
       cost, clear, rain, conflict, expected_x100 / 100.0 AS expected, worst
FROM ranked WHERE expected_rank = 1
UNION ALL
SELECT 'Worst-case turnout', RTRIM(funded_schools, ', '),
       cost, clear, rain, conflict, expected_x100 / 100.0, worst
FROM ranked WHERE worst_rank = 1;
