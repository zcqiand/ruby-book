# 变量头：TOKEN 为一枚带 tenant_id claim 的有效访问令牌（取得方式见第 35 章）
BASE=http://localhost:5106/api/v1
TENANT=<令牌 claim 里的那个租户 id>

# ① 缝不对：预期 403，回执 FORBIDDEN，报文 tenant mismatch（OTHER_TENANT 是别家租户的 id）
curl -s "$BASE/tenants/$OTHER_TENANT/members" -H "Authorization: Bearer $TOKEN"

# ② 建人：预期 200，回执单对象（扁平视图）
curl -s -X POST "$BASE/tenants/$TENANT/members" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"username":"zhangsan","password":"passw0rd!","email":"zhangsan@example.com"}'

# ③ 请人：预期 200，回执嵌套视图，user 块 status 为 invited
curl -s -X POST "$BASE/tenants/$TENANT/members/invitations" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" -d '{"email":"lisi@example.com"}'

# ④ 成员列表：预期 200，信封四键，page 缺省 0；再带 ?status=invited 重发，total 随之变小
curl -s "$BASE/tenants/$TENANT/members" -H "Authorization: Bearer $TOKEN"

# ⑤ 详情：预期 200，把 <userId> 换成 ② 回执里的 id
curl -s "$BASE/tenants/$TENANT/members/<userId>" -H "Authorization: Bearer $TOKEN"

# ⑥ 停用：预期 200，回执 status 为 suspended
curl -s -X PATCH "$BASE/tenants/$TENANT/members/<userId>/status" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" -d '{"status":"suspended"}'

# ⑦ 退伙：预期 204 无响应体；原样重发一次，预期 404（先寻址后删）
curl -s -o /dev/null -w "%{http_code}\n" -X DELETE "$BASE/tenants/$TENANT/members/<userId>" \
  -H "Authorization: Bearer $TOKEN"