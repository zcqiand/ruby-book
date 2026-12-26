# ⑦ 借一条最小样品记录当靶子（样品接口第 28 章正讲）——预期 200
curl -s -X POST "$BASE/samples" -H "$AUTH" -H "$CT" -d '{
  "receiptId": "'"$RID"'",
  "sampleCode": "YP-2026-0001"
}'
SID=<用 ⑦ 回执里的真实 id 替换>

# ⑧ ext 缺键——预期 400，message "ext is required"
curl -s -o /dev/null -w '%{http_code}\n' -X PUT "$BASE/samples/$SID/ext" -H "$AUTH" -H "$CT" -d '{}'

# ⑨ ext 补录两个自定义键——预期 200，回执 ext 原样回显
#    （再补一次会整体顶掉这两个键，合并是前端职责）
curl -s -X PUT "$BASE/samples/$SID/ext" -H "$AUTH" -H "$CT" -d '{
  "ext": { "samplingDepth": "0.5m", "curingCondition": "标准养护" }
}'

# ⑩ 删除接样单——预期 204，级联带走名下样品
curl -s -o /dev/null -w '%{http_code}\n' -X DELETE "$BASE/receipts/$RID" -H "$AUTH"

# ⑪ 复查那条样品——预期 404（samples_receipt_fk ON DELETE cascade 生效）
curl -s -o /dev/null -w '%{http_code}\n' "$BASE/samples/$SID" -H "$AUTH"