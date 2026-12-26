    def persist_token_pair(client_id, user_id, tenant_id, scope)
      now = Time.now
      access = OauthAccessToken.create!(
        token_id: "at_#{SecureRandom.uuid}", access_token: 'n/a', client_id: client_id,
        user_id: user_id, tenant_id: tenant_id, scope: scope,
        expires_at: now + 1.hour, revoked: false
      )
      refresh = "rt_#{SecureRandom.uuid}"
      OauthRefreshToken.create!(
        refresh_token: refresh, access_token_id: access.id, client_id: client_id,
        user_id: user_id, tenant_id: tenant_id, expires_at: now + 30.days, revoked: false
      )
      [access, refresh]
    end