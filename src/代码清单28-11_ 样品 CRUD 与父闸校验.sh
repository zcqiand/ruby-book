# 变量头：令牌按第 21 章两步通行证取得，RID 为已有接样单 id
BASE=http://localhost:5206/api
TOKEN=<第 21 章两步通行证取得的访问令牌>
AUTH="Authorization: Bearer $TOKEN"
CT="Content-Type: application/json"

# ① 创建样品（挂 RID 下，带两个 ext 自定义键）——预期 200，id 以 S- 开头，ext 原样回显
curl -s -X POST "$BASE/samples" -H "$AUTH" -H "$CT" -d '{
  "receiptId": "'"$RID"'",
  "sampleCode": "YP-2026-0001",
  "sampleName": "C30混凝土试块",
  "ext": { "samplingDepth": "0.5m", "curingCondition": "标准养护" }
}'
SID=<用 ① 回执里的真实 id 替换>

# ② receiptId 瞎填——预期 404，message 指名 "Receipt not found"（服务层显式查的回执）
curl -s -o /dev/null -w '%{http_code}\n' -X POST "$BASE/samples" -H "$AUTH" -H "$CT" -d '{
  "receiptId": "R-not-exist",
  "sampleCode": "YP-2026-0002"
}'

# ③ 按单列样品——预期 200，业务域信封
curl -s "$BASE/samples?receiptId=$RID" -H "$AUTH"

# ④ 创建检测记录（挂 SID 下）——预期 200，id 以 TR- 开头
curl -s -X POST "$BASE/test-records" -H "$AUTH" -H "$CT" -d '{
  "sampleId": "'"$SID"'",
  "parameterCode": "<参数字典里已登记的编码>",
  "requirement": "≥30MPa",
  "result": "32.1MPa"
}'
TRID=<用 ④ 回执里的真实 id 替换>

# ⑤ sampleId 瞎填——预期 400（test_records_sample_fk 外键拦回，与 ② 的 404 对照）
curl -s -o /dev/null -w '%{http_code}\n' -X POST "$BASE/test-records" -H "$AUTH" -H "$CT" -d '{
  "sampleId": "S-not-exist",
  "parameterCode": "<同上>",
  "requirement": "≥30MPa",
  "result": "32.1MPa"
}'

# ⑥ 按样品列检测记录——预期 200，业务域信封
curl -s "$BASE/test-records?sampleId=$SID" -H "$AUTH"