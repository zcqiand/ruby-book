# 变量头：口令与 clientId 均为演示值；CLIENT 须为在册应用标识
BASE=http://localhost:5106/api/v1

# ① 缺 clientId：预期 400，报文 clientId: is required
curl -s -X POST "$BASE/auth/login" -H "Content-Type: application/json" \
  -d '{"username":"zhangsan","password":"passw0rd!"}'

# ② 未知用户：预期 401，回执 INVALID_CREDENTIALS（clientId 此时还没轮到验）
curl -s -X POST "$BASE/auth/login" -H "Content-Type: application/json" \
  -d '{"username":"ghost","password":"whatever1","clientId":"acme-web"}'

# ③ 错密码（zhangsan）：预期 401，回执与 ② 逐字同形
curl -s -X POST "$BASE/auth/login" -H "Content-Type: application/json" \
  -d '{"username":"zhangsan","password":"wrongpass","clientId":"acme-web"}'

# ④ 失败锁定（wangwu）：错口令连发五次全是 401；第六次改用正确口令，预期 423 空体
for i in 1 2 3 4 5; do
  curl -s -o /dev/null -w "attempt $i: %{http_code}\n" -X POST "$BASE/auth/login" \
    -H "Content-Type: application/json" \
    -d '{"username":"wangwu","password":"wrongpass","clientId":"acme-web"}'
done
curl -s -o /dev/null -w "attempt 6: %{http_code}\n" -X POST "$BASE/auth/login" \
  -H "Content-Type: application/json" \
  -d '{"username":"wangwu","password":"passw0rd!","clientId":"acme-web"}'

# ⑤ 正确登录：预期 200，九键回执（wangwu 在锁定期，改用 zhangsan）
curl -s -X POST "$BASE/auth/login" -H "Content-Type: application/json" \
  -d '{"username":"zhangsan","password":"passw0rd!","clientId":"acme-web"}'
# 从回执取值：TOKEN=<accessToken>；TENANT=<currentTenantId>

# ⑥ 登出：预期 204 空体；同一枚令牌再打租户面，预期 200（无撤销现场）
curl -s -o /dev/null -w "%{http_code}\n" -X POST "$BASE/auth/logout" \
  -H "Authorization: Bearer $TOKEN"
curl -s "$BASE/tenants/$TENANT/members" -H "Authorization: Bearer $TOKEN"