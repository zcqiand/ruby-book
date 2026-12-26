# 更新：靠路径里的 :code 定位，只带要改的字段
curl -s -X PUT http://localhost:5206/api/catalog/models/MODEL-001 \
  -H "Authorization: Bearer <令牌>" \
  -H "Content-Type: application/json" \
  -d '{"name":"pH计（升级款）","sortOrder":2}'

# 删除：成功时 HTTP 204，没有响应体（-i 让 curl 显示状态行）
curl -s -i -X DELETE http://localhost:5206/api/catalog/models/MODEL-001 \
  -H "Authorization: Bearer <令牌>"