# ④ 数据录入站 return 退回——预期 200，ok:true，flowStatus 回到 task_assignment
curl -s -X POST "$BASE/receipts/data-entry/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "return", "operator": "王检验", "reason": "参数录错，退回补录"
}'

# ⑤ 任务分配站再退一次——预期 200，ok:true，flowStatus 回到 receiving（相邻可退）
curl -s -X POST "$BASE/receipts/assigning/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "return", "operator": "王检验"
}'

# ⑥ 撤回（单已回接样站）——预期 200，ok:true，flowStatus 仍是 receiving：原站自转移，
#    lastSubmittedBy 清空（③ 写入、④⑤ 退回保留、⑥ 撤回清空，详情回执里可全程追踪）
curl -s -X POST "$BASE/receipts/receiving/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "withdraw", "operator": "李接样"
}'

# ⑦ 重新出发——预期 200，ok:true，flowStatus 变为 task_assignment
curl -s -X POST "$BASE/receipts/receiving/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "submit", "operator": "李接样"
}'

# ⑧ 操作人缺失——预期 400（整批闸，{code: "BAD_REQUEST", message: "operator is required"}）
curl -s -o /dev/null -w '%{http_code}\n' -X POST "$BASE/receipts/receiving/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "submit"
}'