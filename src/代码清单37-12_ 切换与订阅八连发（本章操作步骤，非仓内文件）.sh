# 变量头：TOKEN 与 TENANT 见第35章 ⑤；CLIENT 为在册应用标识（演示前提同第35章）
BASE=http://localhost:5106/api/v1
CLIENT=acme-web

# ① 我的租户列表：预期 200，裸数组一枚成员行（不穿信封）
curl -s "$BASE/me/tenants" -H "Authorization: Bearer $TOKEN"

# ② 切到不存在的租户：预期 404，报文 tenant not found
curl -s -X POST "$BASE/me/tenants/00000000-0000-0000-0000-000000000000/switch" \
  -H "Authorization: Bearer $TOKEN"

# ③ 切换当前租户：预期 200，四键回执
curl -s -X POST "$BASE/me/tenants/$TENANT/switch" -H "Authorization: Bearer $TOKEN"
# 从回执取值：TOKEN2=<accessToken>

# ④ 订阅应用：预期 200，单对象五键，expireTime 键不出场（收下不落库，空值键剔除）
curl -s -X POST "$BASE/tenants/$TENANT/applications" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"clientId":"acme-web","expireTime":"2027-10-03T00:00:00+08:00"}'

# ⑤ 列表：预期 200，信封四键，items 里躺着 ④ 这一行
curl -s "$BASE/tenants/$TENANT/applications" -H "Authorization: Bearer $TOKEN"

# ⑥ 更新订阅：预期 200，status 落 0；expireTime 这次真落库
curl -s -X PATCH "$BASE/tenants/$TENANT/applications/$CLIENT" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"status":0,"expireTime":"2027-10-03T00:00:00+08:00"}'

# ⑦ 移除订阅：预期 204；原样重发仍是 204（不预查）
curl -s -o /dev/null -w "%{http_code}\n" -X DELETE "$BASE/tenants/$TENANT/applications/$CLIENT" \
  -H "Authorization: Bearer $TOKEN"

# ⑧ 复查列表：预期 200，items 空数组
curl -s "$BASE/tenants/$TENANT/applications" -H "Authorization: Bearer $TOKEN"