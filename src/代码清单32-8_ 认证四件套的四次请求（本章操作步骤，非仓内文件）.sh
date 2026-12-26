# 变量头：口令为演示值，来自 .env 的 LAB_AUTH_DEV_PASSWORD（与第 21 章一致）
BASE=http://localhost:5206/api

# ① 密码登录：预期 200，回执含 token、refreshToken、user、tenants 四键
curl -s -X POST "$BASE/auth/login" -H "Content-Type: application/json" \
  -d '{"username":"alice","password":"dev123456"}'

# ② 当前会话：预期 200，user + tenants + currentTenantId（此刻缺省 TENANT-001）
curl -s "$BASE/auth/me" -H "Authorization: Bearer <登录回执里的 token>"

# ③ 选租户换发：预期 200，换发携带 tenant_id claim 的新令牌
curl -s -X POST "$BASE/auth/switch-tenant" \
  -H "Authorization: Bearer <登录回执里的 token>" -H "Content-Type: application/json" \
  -d '{"tenantId":"TENANT-002"}'

# ④ 登出：预期 204，无响应体
curl -s -o /dev/null -w "%{http_code}\n" -X POST "$BASE/auth/logout" \
  -H "Authorization: Bearer <换发后的新 token>"