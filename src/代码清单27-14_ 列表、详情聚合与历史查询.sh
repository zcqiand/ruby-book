# ③ 列表按阶段过滤——预期 200，信封 {items, page, pageSize, total}
curl -s "$BASE/receipts?flowStatus=receiving" -H "$AUTH"

# ④ 非法枚举——预期 400，message "Unexpected value 'frozen'"
curl -s -o /dev/null -w '%{http_code}\n' "$BASE/receipts?flowStatus=frozen" -H "$AUTH"

# ⑤ 详情聚合——预期 200，单对象：委托块、单位块、流转块一次拿全
curl -s "$BASE/receipts/$RID" -H "$AUTH"

# ⑥ 流程历史——预期 200，JSON 数组，新单为 []
curl -s "$BASE/receipts/$RID/history" -H "$AUTH"