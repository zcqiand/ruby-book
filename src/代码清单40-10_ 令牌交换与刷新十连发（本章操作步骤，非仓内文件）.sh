# 变量头：TOKEN 与 RT_LOGIN 见第35章 ⑤；SRT 见第37章 ③；CODE_A/CODE_B 见第39章 ⑤（五分钟内用）
BASE=http://localhost:5106/api/v1
REDIRECT=https://acme.example.com/cb

# ① 换错应用：预期 400，INVALID_CLIENT / unknown clientId（总闸在分岔之前，码行不动）
curl -s -X POST "$BASE/oauth/token" -H "Content-Type: application/json" \
  -d '{"grantType":"authorization_code","clientId":"ghost-app","code":"'"$CODE_A"'","redirectUri":"'"$REDIRECT"'"}'

# ② grantType 走错：预期 400，UNSUPPORTED_GRANT_TYPE，报文带原值 password
curl -s -X POST "$BASE/oauth/token" -H "Content-Type: application/json" \
  -d '{"grantType":"password","clientId":"acme-web"}'

# ③ 缺 code：预期 400，INVALID_REQUEST / code is required
curl -s -X POST "$BASE/oauth/token" -H "Content-Type: application/json" \
  -d '{"grantType":"authorization_code","clientId":"acme-web","redirectUri":"'"$REDIRECT"'"}'

# ④ 跳转地址不符：预期 400，INVALID_GRANT / redirectUri mismatch；码行当场删
curl -s -X POST "$BASE/oauth/token" -H "Content-Type: application/json" \
  -d '{"grantType":"authorization_code","clientId":"acme-web","code":"'"$CODE_A"'","redirectUri":"https://acme.example.com/cb/extra"}'

# ⑤ 重放 ④ 的码：预期 400，INVALID_GRANT / code 不存在或已被使用（删行现场）
curl -s -X POST "$BASE/oauth/token" -H "Content-Type: application/json" \
  -d '{"grantType":"authorization_code","clientId":"acme-web","code":"'"$CODE_A"'","redirectUri":"'"$REDIRECT"'"}'

# ⑥ 正换：预期 200，八键回执
curl -s -X POST "$BASE/oauth/token" -H "Content-Type: application/json" \
  -d '{"grantType":"authorization_code","clientId":"acme-web","code":"'"$CODE_B"'","redirectUri":"'"$REDIRECT"'"}'
# 从回执取值：TK2=<accessToken>；RT2=<refreshToken>

# ⑦ 刷新交换对：预期 200，八键，scope 原样 menus；RT2 随即作废
curl -s -X POST "$BASE/oauth/token" -H "Content-Type: application/json" \
  -d '{"grantType":"refresh_token","clientId":"acme-web","refreshToken":"'"$RT2"'"}'
# 从回执取值：RT3=<refreshToken>

# ⑧ 重放 RT2：预期 400，INVALID_GRANT / revoked refresh_token
curl -s -X POST "$BASE/oauth/token" -H "Content-Type: application/json" \
  -d '{"grantType":"refresh_token","clientId":"acme-web","refreshToken":"'"$RT2"'"}'

# ⑨ 拿切换的 saas-rt- 来刷：预期 400，INVALID_GRANT / refresh token 不存在
curl -s -X POST "$BASE/oauth/token" -H "Content-Type: application/json" \
  -d '{"grantType":"refresh_token","clientId":"acme-web","refreshToken":"'"$SRT"'"}'

# ⑩ 拿登录的 rt_ 来刷：预期 200，八键，scope 空串；登录对就此轮换，RT_LOGIN 作废
curl -s -X POST "$BASE/oauth/token" -H "Content-Type: application/json" \
  -d '{"grantType":"refresh_token","clientId":"acme-web","refreshToken":"'"$RT_LOGIN"'"}'