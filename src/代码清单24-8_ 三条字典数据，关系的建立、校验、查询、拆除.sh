TOKEN="<第21章两步通行证换来的令牌>"
AUTH="Authorization: Bearer $TOKEN"
CT="Content-Type: application/json"
BASE=http://localhost:5206/api

# ① 造数据：一个专业、一个对象、一份标准（标准字典与专业同形制，借接口各建一条）
curl -s -X POST $BASE/inspection/specialties -H "$AUTH" -H "$CT" \
  -d '{"code":"MAJOR-WATER","officialNo":"RB/T 214-2017","name":"水质检测"}'
curl -s -X POST $BASE/inspection/objects -H "$AUTH" -H "$CT" \
  -d '{"code":"OBJ-COLOR","inspectionSpecialtyCode":"MAJOR-WATER","sourceProjectNo":"P-2026-01","sourceProjectName":"供水水质年检","name":"色度"}'
curl -s -X POST $BASE/inspection/standards -H "$AUTH" -H "$CT" \
  -d '{"code":"STD-5749","name":"GB 5749 生活饮用水卫生标准"}'

# ② 挂关系：色度 ← GB 5749，角色=判定依据 —— HTTP 204
curl -s -o /dev/null -w "%{http_code}\n" -X POST $BASE/inspection/links/object-standard \
  -H "$AUTH" -H "$CT" \
  -d '{"inspectionObjectCode":"OBJ-COLOR","inspectionStandardCode":"STD-5749","role":"JUDGMENT","remark":"判定依据"}'

# ③ 同一对再挂一次，换个角色 —— 三元组不同，两行并存
curl -s -o /dev/null -w "%{http_code}\n" -X POST $BASE/inspection/links/object-standard \
  -H "$AUTH" -H "$CT" \
  -d '{"inspectionObjectCode":"OBJ-COLOR","inspectionStandardCode":"STD-5749","role":"TESTING","remark":"检测依据"}'

# ④ 缺 role：参数闸拦下 —— HTTP 400，message 说 junction link fields must be non-null
curl -s -X POST $BASE/inspection/links/object-standard -H "$AUTH" -H "$CT" \
  -d '{"inspectionObjectCode":"OBJ-COLOR","inspectionStandardCode":"STD-5749"}'

# ⑤ 查关系：按对象列出有两行；追加 &role=JUDGMENT 只看判定依据
curl -s "$BASE/inspection/links/object-standard?inspectionObjectCode=OBJ-COLOR&role=JUDGMENT" -H "$AUTH"

# ⑥ 拆掉判定依据；手滑重拆一次 —— 两发都是 204
curl -s -o /dev/null -w "%{http_code}\n" -X DELETE $BASE/inspection/links/object-standard \
  -H "$AUTH" -H "$CT" \
  -d '{"inspectionObjectCode":"OBJ-COLOR","inspectionStandardCode":"STD-5749","role":"JUDGMENT"}'