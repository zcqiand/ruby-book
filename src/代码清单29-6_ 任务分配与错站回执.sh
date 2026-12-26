# 变量头：令牌按第 21 章两步通行证取得，RID 为已有接样单 id
BASE=http://localhost:5206/api
TOKEN=<第 21 章两步通行证取得的访问令牌>
AUTH="Authorization: Bearer $TOKEN"
CT="Content-Type: application/json"

# ① 任务分配（填字段 + 推进）——预期 200，回执 flowStatus 变为 task_assignment，
#    flowHistory 多一条 {action: submit, from: receiving, to: task_assignment, operator: 王检验}
curl -s -X PUT "$BASE/receipts/$RID/task" -H "$AUTH" -H "$CT" -d '{
  "assigneeId": "U-0001", "assigneeName": "王检验", "plannedTestDate": "2026-10-09"
}'

# ② 拿接样站的门牌，提交一张已分配的单——预期 HTTP 200，逐条回执 ok:false，
#    message "Stage mismatch: requires receiving but is task_assignment"
curl -s -X POST "$BASE/receipts/receiving/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "submit", "operator": "李接样"
}'

# ③ 任务分配提交——预期 200，ok:true，flowStatus 变为 data_entry，lastSubmittedBy 写入王检验
curl -s -X POST "$BASE/receipts/assigning/act" -H "$AUTH" -H "$CT" -d '{
  "ids": ["'"$RID"'"], "action": "submit", "operator": "王检验"
}'