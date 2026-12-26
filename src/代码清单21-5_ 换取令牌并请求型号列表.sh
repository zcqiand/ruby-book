# 第一步：向演示登录通道要一张通行证（口令来自 .env 里的 LAB_AUTH_DEV_PASSWORD）
curl -s -X POST http://localhost:5206/api/auth/native-login \
  -H "Content-Type: application/json" \
  -d '{"username":"alice","password":"dev123456"}'
# 响应里的 token 字段，就是下一步要用的通行证

# 第二步：带上通行证，请求型号列表
curl -s http://localhost:5206/api/catalog/models \
  -H "Authorization: Bearer <把上一步拿到的 token 粘在这里>"