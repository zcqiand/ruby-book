# 变量头：TOKEN 与 TENANT 见第35章 ⑤；USER 为 zhangsan 的账号 id（第34章 ② 回执的 id）
BASE=http://localhost:5106/api/v1
CLIENT=acme-web

# ① 建角色：预期 200，回执单对象十键，status 为裸整数 1
curl -s -X POST "$BASE/tenants/$TENANT/roles" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"clientId":"acme-web","roleCode":"store-manager","roleName":"店长","description":"门店管理岗位"}'
# 从回执取 id，抄进后续 <roleId> 占位符

# ② 角色列表：预期 200，信封四键，items 里躺着 ① 这一行，isPreset 为 false
curl -s "$BASE/tenants/$TENANT/roles" -H "Authorization: Bearer $TOKEN"

# ③ 更新角色：预期 200，roleName 变「资深店长」；混进的 roleCode 与 status 带了也白带
curl -s -X PATCH "$BASE/tenants/$TENANT/roles/<roleId>" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"roleName":"资深店长","roleCode":"hacked","status":0}'

# ④ 借道建菜单（细账在第38章）：预期 200，从回执取 id 当 <menuId>
curl -s -X POST "$BASE/clients/$CLIENT/menus" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" -d '{"title":"成员管理"}'

# ⑤ 查询授权矩阵：预期 200，menuIds 空数组，updatedAt 等于角色行 updated_at（③ 那次的时刻）
curl -s "$BASE/tenants/$TENANT/roles/<roleId>/menus" -H "Authorization: Bearer $TOKEN"

# ⑥ 整批设置：预期 200，menuIds 收进 <menuId>，updatedAt 前移到当前时刻
curl -s -X PUT "$BASE/tenants/$TENANT/roles/<roleId>/menus" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" -d '{"menuIds":["<menuId>"]}'

# ⑦ 分配角色：预期 200，真角色收下，全零捏造 id 静默丢弃
curl -s -X PUT "$BASE/tenants/$TENANT/members/$USER/roles" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"roleIds":["<roleId>","00000000-0000-0000-0000-000000000000"]}'

# ⑧ 删角色：预期 204；随后复查成员与角色
curl -s -o /dev/null -w "%{http_code}\n" -X DELETE "$BASE/tenants/$TENANT/roles/<roleId>" \
  -H "Authorization: Bearer $TOKEN"
# 复查成员：预期 roleIds 为空数组（分配被连带清掉）
curl -s "$BASE/tenants/$TENANT/members/$USER" -H "Authorization: Bearer $TOKEN"
# 复查角色：预期 404（行已不在）
curl -s -o /dev/null -w "%{http_code}\n" "$BASE/tenants/$TENANT/roles/<roleId>" \
  -H "Authorization: Bearer $TOKEN"