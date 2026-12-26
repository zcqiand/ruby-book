    # 新 refresh 落库（"rt_<uuid>" 30 天）+ HS256 access JWT（镜像 persistTokenPair）
    def issue(client_id, user_id, tenant_id, scope)
      _, refresh = persist_token_pair(client_id, user_id, tenant_id, scope)
      {
        access_token: Auth::JwtVerifier.encode({ sub: user_id, tenant_id: tenant_id }),
        refresh_token: refresh,
        token_type: 'Bearer',
        expires_in: ENV.fetch('JWT_TTL_SECONDS').to_i,
        scope: scope.to_s.split(',').join(' '),
        user_id: user_id,
        client_id: client_id,
        tenant_id: tenant_id
      }
    end