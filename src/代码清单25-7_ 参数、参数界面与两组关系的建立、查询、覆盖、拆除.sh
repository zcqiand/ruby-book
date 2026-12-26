TOKEN="<第21章两步通行证换来的令牌>"
AUTH="Authorization: Bearer $TOKEN"
CT="Content-Type: application/json"
BASE=http://localhost:5206/api

# ① 造数据：一份标准（沿用24章口径）、一个参数、一张参数界面
curl -s -X POST $BASE/inspection/standards -H "$AUTH" -H "$CT" \
  -d '{"code":"STD-5749","name":"GB 5749 生活饮用水卫生标准"}'
curl -s -X POST $BASE/inspection/parameters -H "$AUTH" -H "$CT" \
  -d '{"code":"PARAM-COLOR","name":"色度","unit":"度"}'
curl -s -X POST $BASE/param-interfaces -H "$AUTH" -H "$CT" \
  -d '{"code":"IF-WATER-ROUTINE","name":"水质常规录入页","componentPath":"/entry/water-routine","sortOrder":1}'

# ② 标准↔参数挂上：GB 5749 服务色度 —— HTTP 204
curl -s -o /dev/null -w "%{http_code}\n" -X POST $BASE/inspection/links/standard-parameter \
  -H "$AUTH" -H "$CT" \
  -d '{"inspectionStandardCode":"STD-5749","inspectionParameterCode":"PARAM-COLOR"}'

# ③ 双向查：只给标准码，得这份标准服务的全部参数
curl -s "$BASE/inspection/links/standard-parameter?inspectionStandardCode=STD-5749" -H "$AUTH"

# ④ 参数↔界面挂上，关系行带上 config —— HTTP 204
curl -s -o /dev/null -w "%{http_code}\n" -X POST $BASE/param-interfaces/links \
  -H "$AUTH" -H "$CT" \
  -d '{"inspectionParameterCode":"PARAM-COLOR","paramInterfaceCode":"IF-WATER-ROUTINE","reportNameCode":"RN-WATER","config":{"group":"感官性状","sortOrder":3}}'

# ⑤ 查关系：GET /param-interfaces/links 实际落进 get_param_interface，
#    被哨兵转发到列表动作 —— 客户端无感，服务端多走一跳
curl -s "$BASE/param-interfaces/links?inspectionParameterCode=PARAM-COLOR" -H "$AUTH"

# ⑥ 换份 config 重发④：仍是一行、整行覆盖；随后连拆两发 —— 两发都是 204
curl -s -o /dev/null -w "%{http_code}\n" -X POST $BASE/param-interfaces/links -H "$AUTH" -H "$CT" \
  -d '{"inspectionParameterCode":"PARAM-COLOR","paramInterfaceCode":"IF-WATER-ROUTINE","reportNameCode":"RN-WATER","config":{"group":"感官性状","sortOrder":5}}'
curl -s -o /dev/null -w "%{http_code}\n" -X DELETE $BASE/param-interfaces/links -H "$AUTH" -H "$CT" \
  -d '{"inspectionParameterCode":"PARAM-COLOR","paramInterfaceCode":"IF-WATER-ROUTINE"}'
curl -s -o /dev/null -w "%{http_code}\n" -X DELETE $BASE/param-interfaces/links -H "$AUTH" -H "$CT" \
  -d '{"inspectionParameterCode":"PARAM-COLOR","paramInterfaceCode":"IF-WATER-ROUTINE"}'