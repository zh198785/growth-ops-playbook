# Growth Operations 增长运营系统

## 系统概述

这是一套 Claude Code 增长运营自动化系统，专为**任意产品**的拉新运营转化而设计。
基于增长运营专家 + Claude Code AI专家的联合方案，覆盖从获客到变现的完整增长链路。

## 可用的增长运营 Skills

| 快捷键 | Skill | 功能 |
|--------|-------|------|
| `alt+shift+g` | `/growth-metrics-analysis` | 分析增长KPI、留存队列、CAC/LTV |
| `alt+shift+e` | `/product-experimentation` | 设计A/B测试、样本量计算、实验分析 |
| `alt+shift+v` | `/viral-growth-loops` | 设计裂变机制、推荐计划、K因子优化 |
| `alt+shift+c` | `/content-distribution-strategy` | 内容营销、SEO、HN/Reddit/Twitter分发 |
| `alt+shift+r` | `/conversion-rate-optimization` | 落地页优化、表单优化、付费转化 |
| `alt+shift+t` | `/user-retention-strategy` | 提升D7/D30留存、召回策略、习惯养成 |
| `alt+shift+p` | `/paid-acquisition-optimization` | Google/Facebook广告优化、ROAS提升 |
| `alt+shift+a` | `/growth-analytics-automation` | 埋点设计、自动报告、数据看板 |

## 北极星指标 (North Star Metric)

```
NSM = 月度活跃付费用户数 × 人均月度核心任务完成量

解读: 代表真实价值交付，同时反映商业健康度
```

## 增长漏斗目标

```
认知 → 注册 → 激活 → 留存 → 付费 → 传播

目标:
- 注册转化率:    3%+ (流量→注册)
- 激活率:        60%+ (注册→完成首个任务)
- D7 留存:       40%+
- D30 留存:      25%+
- 免费→付费:     8%+
- K因子:         0.3+
```

## 10大核心拉新场景

### 高优先级场景
1. **GitHub 开源项目拦截** — 在热门仓库Issues中展示真实使用案例
2. **竞品负面评论截流** — 监控Copilot/Cursor用户抱怨，精准触达
3. **HackerNews/Reddit 有机增长** — Show HN + 技术深度内容
4. **KOL合作推广** — Tier 1/2/3 开发者KOL分层合作

### 中优先级场景
5. **SEO 内容矩阵** — 覆盖高意图关键词的技术博客
6. **Stack Overflow 问答植入** — 在热门问题回答中自然展示
7. **技术博客/Newsletter 投放** — TLDR Tech等渠道赞助
8. **AI/ML 工程师社群渗透** — LangChain、LlamaIndex社区

### 长期场景
9. **企业团队 B2B 渗透** — Tech Lead/CTO LinkedIn精准触达
10. **开发者教育平台合作** — LeetCode/Coursera等平台联合

## 20个可自动化任务 (按优先级)

### 立即执行 (高优先级)
| # | 任务 | 触发频率 |
|---|------|--------|
| 1 | GitHub Trending 项目 Demo 自动生成 | 每日 09:00 |
| 2 | 竞品负面评论监控 + 回复草稿 | 每2小时 |
| 3 | SEO内容自动生产流水线 | 每周5篇 |
| 4 | 用户评价自动收集与展示 | 实时 |
| 5 | 个性化Onboarding邮件序列 | 行为触发 |
| 6 | HN/Reddit 话题监控与参与 | 每小时 |
| 7 | 产品功能更新公告自动化 | 版本发布时 |
| 8 | 开发者KOL识别与触达 | 每月一次 |

### 重要任务 (中优先级)
| # | 任务 | 触发频率 |
|---|------|--------|
| 9 | A/B测试内容自动化框架 | 持续 |
| 10 | 用户分层与精准再营销 | 实时 |
| 11 | 技术问答社区自动监控 | 每日 |
| 12 | 竞品对比页面自动更新 | 每周 |
| 13 | 用户成功案例挖掘 | 每月 |
| 14 | 付费转化触发自动化 | 行为触发 |
| 15 | 产品使用数据洞察报告 | 每周 |

## 关键指标体系

### 获客指标
- 日注册量、周环比增长
- 各渠道注册占比 (自然 > 40%)
- CAC by 渠道
- 病毒系数 K

### 激活指标
- 安装完成率 (目标 > 80%)
- 首次使用率 (目标 > 60%)
- D1 留存率 (目标 > 70%)

### 留存指标
- D7 留存 (目标 > 40%)
- D30 留存 (目标 > 25%)
- 月流失率 (目标 < 5%)
- DAU/MAU 比 (目标 > 25%)

### 变现指标
- 免费→付费转化率 (目标 > 8%)
- ARPU (月度)
- LTV:CAC 比值 (目标 > 3x)
- 月流失率 (目标 < 5%)

## 文件结构

```
growth-ops/
├── CLAUDE.md              # 本文件 (项目上下文)
├── .growth/
│   ├── metrics-baseline.json  # KPI基线数据
│   ├── alerts.json            # 告警规则配置
│   ├── experiments.json       # 实验追踪记录
│   └── targets.json           # 增长目标配置
├── scripts/
│   ├── daily-report.sh        # 每日增长报告
│   ├── alert-checker.sh       # 指标告警检查
│   └── sync-analytics.sh      # 数据同步脚本
├── queries/
│   ├── retention-cohort.sql   # 留存队列分析
│   ├── conversion-funnel.sql  # 转化漏斗分析
│   └── daily-metrics.sql      # 日度指标查询
└── docs/
    ├── growth-playbook.md     # 增长运营手册
    └── experiment-log.md      # 实验记录日志
```

## 使用示例

```bash
# 分析昨日增长数据
"帮我分析昨天的注册和激活数据，找出异常"

# 设计A/B测试
"我想测试注册表单减少到3个字段，帮我设计实验方案"

# 规划内容营销
"为Claude Code设计下个月的GitHub/HN内容分发计划"

# 裂变设计
"帮我设计一套开发者推荐计划，目标K因子达到0.5"

# 付费转化优化
"分析我们的付费转化漏斗，找到最大流失点"
```

## 增长运营核心原则

> 开发者是最难被"营销"的群体，他们对虚假宣传高度敏感。
> 所有增长策略的底层逻辑必须是**真实价值交付** + **开发者社区文化尊重**。
> 用产品说话，用数据说话，用真实用户的成功故事说话。
