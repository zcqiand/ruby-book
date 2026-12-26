# 变量头：令牌按第 21 章两步通行证取得
BASE=http://localhost:5206/api
TOKEN=<第 21 章两步通行证取得的访问令牌>
AUTH="Authorization: Bearer $TOKEN"
CT="Content-Type: application/json"

# ① 创建接样单（挂在刚签的合同下）——预期 200，回执 flowStatus 为 "receiving"、
#    flowHistory 为 []、id 以 R- 开头；categoryCode 用库里已登记的报告名称编码
curl -s -X POST "$BASE/receipts" -H "$AUTH" -H "$CT" -d '{
  "contractId": "'"$CID"'",
  "commissionCode": "WT-2026-0001",
  "commissionDate": "2026-09-29",
  "categoryCode": "<报告名称字典里已登记的编码>",
  "receivedBy": "李接样",
  "sampleSource": "委托送检",
  "testCategory": "混凝土结构检测"
}'
RID=<用 ① 回执里的真实 id 替换>

# ② contractId 瞎填一个——预期 404，message 指名 "Contract not found"
curl -s -o /dev/null -w '%{http_code}\n' -X POST "$BASE/receipts" -H "$AUTH" -H "$CT" -d '{
  "contractId": "C-not-exist",
  "commissionCode": "WT-2026-0002",
  "commissionDate": "2026-09-29",
  "categoryCode": "<同上>",
  "receivedBy": "李接样",
  "sampleSource": "委托送检",
  "testCategory": "混凝土结构检测"
}'