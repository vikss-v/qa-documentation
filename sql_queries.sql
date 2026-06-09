SELECT * FROM test_cases;

SELECT id, title, status
FROM test_cases
WHERE status = 'FAIL';

SELECT id, title, priority
FROM test_cases
WHERE priority = 'HIGH'
ORDER BY id;

SELECT *
FROM test_cases
WHERE title LIKE '%API%';

SELECT b.id AS bug_id,
       b.title AS bug_title,
       b.severity,
       b.status,
       tc.title AS test_case_title
FROM bugs b
JOIN test_cases tc ON b.test_case_id = tc.id;

SELECT b.id,
       b.title,
       b.severity,
       tc.title AS test_case
FROM bugs b
JOIN test_cases tc ON b.test_case_id = tc.id
WHERE b.status = 'OPEN'
  AND tc.status = 'FAIL';

SELECT status,
       COUNT(*) AS total
FROM test_cases
GROUP BY status
ORDER BY total DESC;

SELECT severity,
       COUNT(*) AS total
FROM bugs
GROUP BY severity
ORDER BY total DESC;

SELECT environment,
       COUNT(*) AS total_runs,
       SUM(CASE WHEN status = 'PASS' THEN 1 ELSE 0 END) AS passed,
       ROUND(
           SUM(CASE WHEN status = 'PASS' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
       ) AS pass_rate_percent
FROM test_runs
GROUP BY environment;

SELECT tc.id,
       tc.title,
       COUNT(*) AS fail_count
FROM test_runs tr
JOIN test_cases tc ON tr.test_case_id = tc.id
WHERE tr.status = 'FAIL'
GROUP BY tc.id, tc.title
ORDER BY fail_count DESC
LIMIT 5;

SELECT id, title
FROM test_cases
WHERE id NOT IN (
    SELECT DISTINCT test_case_id FROM bugs
);

SELECT status,
       COUNT(*) AS count
FROM test_runs
WHERE run_date >= CURRENT_DATE - INTERVAL '30 days'
GROUP BY status;