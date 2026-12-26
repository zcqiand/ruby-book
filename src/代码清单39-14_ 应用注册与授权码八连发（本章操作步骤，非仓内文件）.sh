# 变量头：TOKEN 见第35章 ⑤；acme-web 此前只是演示前提，① 负责正式落户口
BASE=http://localhost:5106/api/v1

# ① 创建 OAuth 应用：预期 200（创建类端点非 201），回执十二键不含 clientSecret
curl -s -X POST "$BASE/admin/clients" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"clientId":"acme-web","clientName":"艾克米工作台","clientSecret":"s3cret-acme-web","grantTypes":"authorization_code,refresh_token","redirectUris":"https://acme.example.com/cb","scopes":"menus,profile"}'

# ② 应用列表：预期 200，信封四键，items 里躺着 ① 这一行
curl -s "$BASE/admin/clients" -H "Authorization: Bearer $TOKEN"

# ③ 更新应用：预期 200，clientName 改动落库；混进的 clientSecret 与 grantTypes 带了也白带
curl -s -X PATCH "$BASE/admin/clients/acme-web" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"clientName":"艾克米工作台（新）","clientSecret":"hacked","grantTypes":"password"}'

# ④ 公共元数据：不带令牌裸跑，预期 200 三键；换不存在的应用预期 404
curl -s "$BASE/clients/acme-web"
curl -s "$BASE/clients/ghost-app"

# ⑤ 签发授权码：预期 200，回执 code 以 ac_ 打头、state 原样带回
curl -s -X POST "$BASE/oauth/authorize" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"clientId":"acme-web","redirectUri":"https://acme.example.com/cb","responseType":"code","scope":"menus","state":"xyz123"}'
# 从回执取值：CODE=<code>

# ⑥ 白名单外跳转：预期 400，INVALID_REDIRECT_URI（子路径不算数）
curl -s -X POST "$BASE/oauth/authorize" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"clientId":"acme-web","redirectUri":"https://acme.example.com/cb/extra","responseType":"code"}'

# ⑦ responseType 走错：预期 400，报文原话 responseType: must be "code"
curl -s -X POST "$BASE/oauth/authorize" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"clientId":"acme-web","redirectUri":"https://acme.example.com/cb","responseType":"token"}'

# ⑧ 裸奔签码：预期 401，签码链也要持证
curl -s -X POST "$BASE/oauth/authorize" \
  -H "Content-Type: application/json" \
  -d '{"clientId":"acme-web","redirectUri":"https://acme.example.com/cb","responseType":"code"}'