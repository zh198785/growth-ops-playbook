#!/bin/bash
# 每日增长报告自动化脚本
# 使用方式: bash scripts/daily-report.sh
# 或配置 crontab: 0 8 * * * bash ~/growth-ops/scripts/daily-report.sh

set -e

DATE=$(date +%Y-%m-%d)
YESTERDAY=$(date -v-1d +%Y-%m-%d 2>/dev/null || date -d "yesterday" +%Y-%m-%d)
REPORT_FILE=~/growth-ops/reports/daily-${DATE}.md

mkdir -p ~/growth-ops/reports

echo "📊 生成 ${DATE} 增长日报..."

# ==========================================
# 数据获取 (根据实际数据源配置)
# ==========================================

# 方案A: 从 PostgreSQL 数据库获取 (需配置 DATABASE_URL)
if [ -n "$DATABASE_URL" ]; then
  SIGNUPS=$(psql $DATABASE_URL -t -c "SELECT COUNT(*) FROM users WHERE DATE(created_at) = '$YESTERDAY'" 2>/dev/null | tr -d ' ' || echo "N/A")
  ACTIVATED=$(psql $DATABASE_URL -t -c "SELECT COUNT(DISTINCT user_id) FROM events WHERE event_name='first_task_completed' AND DATE(created_at) = '$YESTERDAY'" 2>/dev/null | tr -d ' ' || echo "N/A")
  DAU=$(psql $DATABASE_URL -t -c "SELECT COUNT(DISTINCT user_id) FROM events WHERE DATE(created_at) = '$YESTERDAY'" 2>/dev/null | tr -d ' ' || echo "N/A")
  PAID=$(psql $DATABASE_URL -t -c "SELECT COUNT(*) FROM subscriptions WHERE DATE(started_at) = '$YESTERDAY'" 2>/dev/null | tr -d ' ' || echo "N/A")
else
  echo "⚠️  未配置 DATABASE_URL，使用占位数据"
  SIGNUPS="[配置数据库连接]"
  ACTIVATED="[配置数据库连接]"
  DAU="[配置数据库连接]"
  PAID="[配置数据库连接]"
fi

# ==========================================
# 生成报告
# ==========================================

cat > $REPORT_FILE << EOF
# 增长日报 - ${DATE}

## 核心指标

| 指标 | 数值 | 环比 |
|------|------|------|
| 新注册用户 | ${SIGNUPS} | - |
| 激活用户 | ${ACTIVATED} | - |
| 日活用户 (DAU) | ${DAU} | - |
| 新付费用户 | ${PAID} | - |

## 渠道分布

> 需要配置数据库连接后自动填充

## 重要告警

> 无异常 (或列出告警)

## 今日行动项

- [ ] 检查激活率是否达标 (目标 > 60%)
- [ ] 检查付费转化是否正常
- [ ] 查看用户反馈渠道 (Discord/GitHub Issues)

---
_自动生成于 $(date '+%Y-%m-%d %H:%M:%S')_
EOF

echo "✅ 报告已生成: $REPORT_FILE"

# 可选: 发送到 Slack (需配置 SLACK_WEBHOOK_URL)
if [ -n "$SLACK_WEBHOOK_URL" ]; then
  REPORT_CONTENT=$(cat $REPORT_FILE | head -20)
  curl -s -X POST "$SLACK_WEBHOOK_URL" \
    -H 'Content-type: application/json' \
    -d "{\"text\": \"$(echo "$REPORT_CONTENT" | sed 's/"/\\"/g' | tr '\n' '\n')\"}" > /dev/null
  echo "✅ 报告已发送到 Slack"
fi
