# 变量头：令牌按第 21 章两步通行证取得，RID 为第 27 章开出的接样单 id
BASE=http://localhost:5206/api
TOKEN=<第 21 章两步通行证取得的访问令牌>
AUTH="Authorization: Bearer $TOKEN"
CT="Content-Type: application/json"

# ⓪ 任务分配提交——预期 200，ok:true，flowStatus 变为 data_entry（第 29 章同款，此处补一步）
curl -s -X POST "$BASE/receipts/assigning/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "submit", "operator": "王检验"
}'

# ① 数据录入提交——预期 200，ok:true，flowStatus 变为 review：单据进入报告段
curl -s -X POST "$BASE/receipts/data-entry/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "submit", "operator": "王检验"
}'

# ② 在审核站试撤回——预期 200，ok:false，
#    message "Invalid transition from review with withdraw"（报告段没有 withdraw 的答案）
curl -s -X POST "$BASE/receipts/review/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "withdraw", "operator": "王检验"
}'

# ③ 审核提交——预期 200，ok:true，flowStatus 变为 approval
curl -s -X POST "$BASE/receipts/review/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "submit", "operator": "赵审核"
}'

# ④ 批准提交——预期 200，ok:true，flowStatus 变为 issuance
curl -s -X POST "$BASE/receipts/approve/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "submit", "operator": "钱批准"
}'

# ⑤ 发放提交——预期 200，ok:true，flowStatus 变为 archived：单据走完全场
curl -s -X POST "$BASE/receipts/issuance/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "submit", "operator": "孙发放"
}'