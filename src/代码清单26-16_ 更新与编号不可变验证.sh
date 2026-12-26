# ⑦ 更新：改工程名称，同时把 contractCode 塞进更新体试图改编号——预期 200，
#    回执 projectName 已变、contractCode 仍是 HT-2026-0001（UPDATE_FIELDS 白名单不含它）
curl -s -X PUT "$BASE/contracts/$CID" -H "$AUTH" -H "$CT" -d '{
  "projectName": "高新区三号厂房检测楼（二期）",
  "contractCode": "HACKED-0001"
}'