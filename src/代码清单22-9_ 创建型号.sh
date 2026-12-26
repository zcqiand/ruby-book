curl -s -X POST http://localhost:5206/api/catalog/models \
  -H "Authorization: Bearer <令牌>" \
  -H "Content-Type: application/json" \
  -d '{"code":"MODEL-001","name":"pH计","inspectionObjectCode":"OBJ-001","remark":"台式酸度计","sortOrder":1}'