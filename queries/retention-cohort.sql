-- 用户留存队列分析
-- 文件: queries/retention-cohort.sql
-- 使用: psql $DATABASE_URL -f queries/retention-cohort.sql

WITH cohorts AS (
  -- 定义队列: 按注册周分组
  SELECT
    DATE_TRUNC('week', created_at)::date AS cohort_week,
    id AS user_id
  FROM users
  WHERE created_at >= NOW() - INTERVAL '12 weeks'
),

user_activity AS (
  -- 用户每周活跃情况
  SELECT
    user_id,
    DATE_TRUNC('week', event_time)::date AS active_week
  FROM user_events
  WHERE event_time >= NOW() - INTERVAL '16 weeks'
  GROUP BY 1, 2
),

retention_matrix AS (
  SELECT
    c.cohort_week,
    COUNT(DISTINCT c.user_id) AS cohort_size,
    -- 各周留存数
    COUNT(DISTINCT CASE WHEN ua.active_week = c.cohort_week THEN c.user_id END) AS week_0,
    COUNT(DISTINCT CASE WHEN ua.active_week = c.cohort_week + INTERVAL '1 week' THEN c.user_id END) AS week_1,
    COUNT(DISTINCT CASE WHEN ua.active_week = c.cohort_week + INTERVAL '2 weeks' THEN c.user_id END) AS week_2,
    COUNT(DISTINCT CASE WHEN ua.active_week = c.cohort_week + INTERVAL '4 weeks' THEN c.user_id END) AS week_4,
    COUNT(DISTINCT CASE WHEN ua.active_week = c.cohort_week + INTERVAL '8 weeks' THEN c.user_id END) AS week_8
  FROM cohorts c
  LEFT JOIN user_activity ua ON c.user_id = ua.user_id
  GROUP BY c.cohort_week
)

SELECT
  cohort_week,
  cohort_size,
  ROUND(100.0 * week_0 / cohort_size, 1) AS "D0留存%",
  ROUND(100.0 * week_1 / cohort_size, 1) AS "W1留存%",
  ROUND(100.0 * week_2 / cohort_size, 1) AS "W2留存%",
  ROUND(100.0 * week_4 / cohort_size, 1) AS "W4留存%",
  ROUND(100.0 * week_8 / cohort_size, 1) AS "W8留存%"
FROM retention_matrix
WHERE cohort_size > 0
ORDER BY cohort_week DESC;
