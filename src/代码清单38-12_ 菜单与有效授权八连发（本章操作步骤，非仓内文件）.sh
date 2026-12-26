# 变量头：TOKEN 与 TENANT 见第35章 ⑤；USER 为 zhangsan 的账号 id（第34章 ② 回执的 id）
BASE=http://localhost:5106/api/v1
CLIENT=acme-web

# ① 建父菜单：预期 200，type 回 directory，parentId 为全零 UUID（管理面不转 null）
curl -s -X POST "$BASE/clients/$CLIENT/menus" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"title":"门店工作台","type":"directory"}'
# 从回执取值：MENU1=<id>

# ② 建子菜单：预期 200，perms 带进库
curl -s -X POST "$BASE/clients/$CLIENT/menus" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"title":"经营报表","type":"menu","parentId":"<menuId1>","path":"/reports","perms":"report:view"}'
# 从回执取值：MENU2=<id>

# ③ 建角色：预期 200，九键单对象
curl -s -X POST "$BASE/tenants/$TENANT/roles" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"clientId":"acme-web","roleCode":"store-clerk","roleName":"店员"}'
# 从回执取值：ROLE=<roleId>

# ④ 整批授权：预期 200，menuIds 收进两枚
curl -s -X PUT "$BASE/tenants/$TENANT/roles/$ROLE/menus" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"menuIds":["<menuId1>","<menuId2>"]}'

# ⑤ 分配角色：预期 200，回执 roleIds 一枚真 id
curl -s -X PUT "$BASE/tenants/$TENANT/members/$USER/roles" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"roleIds":["<roleId>"]}'

# ⑥ 有效菜单：预期 200，单键对象，acme-web 打头
curl -s "$BASE/me/menus" -H "Authorization: Bearer $TOKEN"

# ⑦ 招牌动作：清空授权 204，再取 /me/menus 得一对花括号，随后恢复授权
curl -s -o /dev/null -w "%{http_code}\n" -X DELETE "$BASE/tenants/$TENANT/roles/$ROLE/menus" \
  -H "Authorization: Bearer $TOKEN"
curl -s "$BASE/me/menus" -H "Authorization: Bearer $TOKEN"
curl -s -X PUT "$BASE/tenants/$TENANT/roles/$ROLE/menus" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"menuIds":["<menuId1>","<menuId2>"]}'

# ⑧ 更新现场：预期 200，title 改动；混进的 parentId 与 type 带了也白带
curl -s -X PATCH "$BASE/clients/$CLIENT/menus/<menuId2>" -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"title":"经营分析","parentId":"00000000-0000-0000-0000-000000000001","type":"button"}'
# 复查：预期树上「经营报表」已改「经营分析」，仍挂原父级，type 仍 menu
curl -s "$BASE/me/menus" -H "Authorization: Bearer $TOKEN"