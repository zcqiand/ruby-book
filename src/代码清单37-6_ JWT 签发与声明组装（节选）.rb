    # 测试助手：按家族 payload 形状签发 token（仅 test 链用；生产 token 由 springboot IdP 签）。
    def self.encode(payload, ttl: ENV.fetch('JWT_TTL_SECONDS').to_i)
      now = Time.now.to_i
      JWT.encode(
        { **payload, iat: now, exp: now + ttl,
                     iss: ENV.fetch('JWT_ISSUER'), aud: ENV.fetch('JWT_AUDIENCE') },
        ENV.fetch('JWT_SIGNING_KEY'), 'HS256'
      )
    end