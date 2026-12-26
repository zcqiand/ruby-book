# ⑦ 改判——预期 200，回执 verdict 变为「不合格」
curl -s -X PATCH "$BASE/test-records/$TRID/verdict" -H "$AUTH" -H "$CT" -d '{"verdict": "不合格"}'

# ⑧ 普通更新想撤销：verdict 传 null——预期 200，但回执 verdict 仍是「不合格」（compact 把 null 丢了）
curl -s -X PUT "$BASE/test-records/$TRID" -H "$AUTH" -H "$CT" -d '{"verdict": null}'

# ⑨ 改判置 null——预期 200，verdict 回到 null，撤销判定走的是正门
curl -s -X PATCH "$BASE/test-records/$TRID/verdict" -H "$AUTH" -H "$CT" -d '{"verdict": null}'

# ⑩ 删除样品——预期 204，级联带走名下检测记录
curl -s -o /dev/null -w '%{http_code}\n' -X DELETE "$BASE/samples/$SID" -H "$AUTH"

# ⑪ 复查那条检测记录——预期 404（test_records_sample_fk ON DELETE cascade 生效）
curl -s -o /dev/null -w '%{http_code}\n' "$BASE/test-records/$TRID" -H "$AUTH"