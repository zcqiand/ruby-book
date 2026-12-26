# ④ 列表 keyword 过滤（命中编号片段）——预期 200，信封 {items, page, pageSize, total}
curl -s "$BASE/contracts?keyword=HT-2026" -H "$AUTH"

# ⑤ 列表 status 过滤——预期 200
curl -s "$BASE/contracts?status=archived" -H "$AUTH"

# ⑤b 非法 status 查询参数——预期 400，enum_param! 拦下
curl -s -o /dev/null -w '%{http_code}\n' "$BASE/contracts?status=frozen" -H "$AUTH"

# ⑥ 按 id 查详情——预期 200，字段与 ① 回执一致
curl -s "$BASE/contracts/$CID" -H "$AUTH"