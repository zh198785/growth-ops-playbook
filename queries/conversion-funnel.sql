-- 付费转化漏斗分析
-- 文件: queries/conversion-funnel.sql

WITH weekly_cohorts AS (
  SELECT
    DATE_TRUNC('week', created_at)::date AS cohort_week,
    id AS user_id
  FROM users
  WHERE created_at >= NOW() - INTERVAL '8 weeks'
),

funnel AS (
  SELECT
    wc.cohort_week,
    COUNT(DISTINCT wc.user_id) AS signups,

    -- 激活: 完成第一个任务
    COUNT(DISTINCT CASE
      WHEN EXISTS (
        SELECT 1 FROM user_events e
        WHERE e.user_id = wc.user_id
        AND e.event_name = 'first_task_completed'
      ) THEN wc.user_id
    END) AS activated,

    -- D7活跃
    COUNT(DISTINCT CASE
      WHEN EXISTS (
        SELECT 1 FROM user_events e
        WHERE e.user_id = wc.user_id
        AND e.event_time BETWEEN wc.cohort_week AND wc.cohort_week + INTERVAL '7 days'
      ) THEN wc.user_id
    END) AS active_d7,

    -- 付费转化
    COUNT(DISTINCT CASE
      WHEN EXISTS (
        SELECT 1 FROM subscriptions s
        WHERE s.user_id = wc.user_id
        AND s.status = 'active'
      ) THEN wc.user_id
    END) AS paid

  FROM weekly_cohorts wc
  GROUP BY wc.cohort_week
)

SELECT
  cohort_week,
  signups,

  activated,
  ROUND(100.0 * activated / NULLIF(signups, 0), 1) AS "激活率%",

  active_d7,
  ROUND(100.0 * active_d7 / NULLIF(signups, 0), 1) AS "D7留存%",

  paid,
  ROUND(100.0 * paid / NULLIF(activated, 0), 1) AS "激活->付费%",
  ROUND(100.0 * paid / NULLIF(signups, 0), 1) AS "总转化率%"

FROM funnel
WHERE signups > 0
ORDER BY cohort_week DESC;
