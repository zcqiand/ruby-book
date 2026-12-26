# 六发共用两道头，下面不再重复
TOKEN="<第21章两步通行证换来的令牌>"
AUTH="Authorization: Bearer $TOKEN"
CT="Content-Type: application/json"

# ① 合法创建：正门畅通
curl -s -X POST http://localhost:5206/api/catalog/specs \
  -H "$AUTH" -H "$CT" \
  -d '{"code":"SPEC-001","name":"台式酸度计","inspectionObjectCode":"OBJ-001","remark":"实验室常规配置","sortOrder":1}'

# ② 撞码：code 与 ① 重复 —— 数据库唯一索引拦下，HTTP 400
curl -s -X POST http://localhost:5206/api/catalog/specs \
  -H "$AUTH" -H "$CT" \
  -d '{"code":"SPEC-001","name":"冒名顶替"}'

# ③ 缺 code：请求体只有 name —— 参数闸拦下，HTTP 400
curl -s -X POST http://localhost:5206/api/catalog/specs \
  -H "$AUTH" -H "$CT" \
  -d '{"name":"无名氏"}'

# ④ 查无：更新的 code 不存在 —— HTTP 404
curl -s -X PUT http://localhost:5206/api/catalog/specs/NO-SUCH-CODE \
  -H "$AUTH" -H "$CT" \
  -d '{"name":"任意"}'

# ⑤ 空串 name：两道闸都放行 —— 竟然入库（HTTP 200）
curl -s -X POST http://localhost:5206/api/catalog/specs \
  -H "$AUTH" -H "$CT" \
  -d '{"code":"SPEC-VOID","name":""}'

# ⑥ 收尾：把⑤的漏网之鱼删掉
curl -s -o /dev/null -X DELETE http://localhost:5206/api/catalog/specs/SPEC-VOID \
  -H "$AUTH"