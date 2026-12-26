# 变量头：TOKEN 为一枚有效访问令牌（如何取得见第 35 章）
BASE=http://localhost:5106/api/v1

# ① 裸奔试探：预期 401，回执 INVALID_CREDENTIALS，平台管理面持证上岗
curl -s "$BASE/admin/tenants"

# ② 创建租户：预期 200，回执单对象，id 为服务端生成的 UUID
curl -s -X POST "$BASE/admin/tenants" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"tenantKey":"acme-corp","name":"艾克米科技"}'

# ③ 租户列表：预期 200，信封四键，page 缺省 0、pageSize 缺省 20
curl -s "$BASE/admin/tenants" -H "Authorization: Bearer $TOKEN"

# ④ 租户详情：预期 200，把 <id> 换成 ② 回执里的 id
curl -s "$BASE/admin/tenants/<id>" -H "Authorization: Bearer $TOKEN"

# ⑤ 更新租户：预期 200，回执里 status 仍是 active（33.4 的 quirk 现场）
curl -s -X PATCH "$BASE/admin/tenants/<id>" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"name":"艾克米科技（华东）","status":"suspended"}'

# ⑥ 删除租户：预期 204 无响应体；原样重发一次仍是 204（不预查）
curl -s -o /dev/null -w "%{http_code}\n" -X DELETE "$BASE/admin/tenants/<id>" \
  -H "Authorization: Bearer $TOKEN"