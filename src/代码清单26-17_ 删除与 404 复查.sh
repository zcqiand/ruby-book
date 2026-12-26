# ⑧ 删除——预期 204，无响应体
curl -s -o /dev/null -w '%{http_code}\n' -X DELETE "$BASE/contracts/$CID" -H "$AUTH"

# ⑨ 再查已删合同——预期 404 NOT_FOUND（concern 覆写生效；启发式未被覆写时会误判 400）
curl -s -o /dev/null -w '%{http_code}\n' "$BASE/contracts/$CID" -H "$AUTH"