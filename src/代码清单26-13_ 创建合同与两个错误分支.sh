# 变量头：令牌按第 21 章两步通行证取得
BASE=http://localhost:5206/api
TOKEN=<第 21 章两步通行证取得的访问令牌>
AUTH="Authorization: Bearer $TOKEN"
CT="Content-Type: application/json"

# ① 创建合同（六个必填字段齐全）——预期 200，从回执复制 "id" 值填入下方 CID
curl -s -X POST "$BASE/contracts" -H "$AUTH" -H "$CT" -d '{
  "contractCode": "HT-2026-0001",
  "clientUnit": "华城建设集团有限公司",
  "projectName": "高新区三号厂房检测楼",
  "constructionUnit": "华城建设集团有限公司",
  "witnessUnit": "市工程质量检测中心",
  "witness": "陈志明"
}'
CID=<用 ① 回执里的真实 id 替换>