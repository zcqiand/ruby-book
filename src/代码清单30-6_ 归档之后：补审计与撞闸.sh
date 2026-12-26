# ⑥ 归档站再提交——预期 200，ok:true，flowStatus 仍是 archived（自转移）：
#    flowHistory 多一条 {action: submit, from: archived, to: archived,
#    reason: "archived: post-archive audit"}（reason 未传，走缺省补审计）
curl -s -X POST "$BASE/receipts/archived/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "submit", "operator": "孙发放"
}'

# ⑦ 归档站试退回——预期 200，ok:false，
#    message "Action not allowed: archived accepts only submit but got return"
curl -s -X POST "$BASE/receipts/archived/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "return", "operator": "孙发放"
}'

# ⑧ 流程历史对账——预期 200，从接样开单到补审计逐条在案
curl -s "$BASE/receipts/$RID/history" -H "$AUTH"

# ⑨ 归档站打开详情——预期 200，flowStatus 为 archived（详情端点没变，阶段视角在动）
curl -s "$BASE/receipts/$RID" -H "$AUTH"