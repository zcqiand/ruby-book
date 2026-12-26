# 变量头：令牌按第 21 章两步通行证取得；<码表 code> 取第 25 章报告名称码表中的任一 code
BASE=http://localhost:5206/api
TOKEN=<第 21 章两步通行证取得的访问令牌>
AUTH="Authorization: Bearer $TOKEN"

# ① 全量报表：预期 200，summaryName 为「报告汇总（ALL）」，行按委托日期倒序
curl -s "$BASE/summary" -H "$AUTH"

# ② 按类别收窄：预期 200，rows 只剩该类别；传 ALL 与不传等价
curl -s "$BASE/summary?categoryCode=<码表 code>" -H "$AUTH"

# ③ 加日期窗：预期 200，只数 9 月委托的单，两窗各单开也合法
curl -s "$BASE/summary?dateFrom=2026-09-01&dateTo=2026-09-30" -H "$AUTH"

# ④ 仪表盘统计：预期 200，九键一次点名
curl -s "$BASE/summary/stats" -H "$AUTH"