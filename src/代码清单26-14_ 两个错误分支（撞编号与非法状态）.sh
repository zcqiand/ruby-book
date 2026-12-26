# ② 同租户同编号再创建——预期 400，message 以 "constraint violation:" 开头（撞唯一索引）
curl -s -o /dev/null -w '%{http_code}\n' -X POST "$BASE/contracts" -H "$AUTH" -H "$CT" -d '{
  "contractCode": "HT-2026-0001",
  "clientUnit": "另一家委托单位",
  "projectName": "另一个工程",
  "constructionUnit": "另一家施工单位",
  "witnessUnit": "另一见证单位",
  "witness": "另一见证人"
}'

# ③ status 传非法值创建——预期 400，message "Unexpected value 'frozen'"
curl -s -o /dev/null -w '%{http_code}\n' -X POST "$BASE/contracts" -H "$AUTH" -H "$CT" -d '{
  "contractCode": "HT-2026-0002",
  "clientUnit": "华城建设集团有限公司",
  "projectName": "高新区三号厂房检测楼",
  "constructionUnit": "华城建设集团有限公司",
  "witnessUnit": "市工程质量检测中心",
  "witness": "陈志明",
  "status": "frozen"
}'