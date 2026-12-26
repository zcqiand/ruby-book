    def persist_token_pair(user, tenant_id)
      now = Time.now
      token = OauthAccessToken.create!(
        token_id: "at_#{SecureRandom.uuid}",
        access_token: 'n/a',
        client_id: @client_id,
        user_id: user.id,
        tenant_id: tenant_id,
        expires_at: now + 1.hour,
        revoked: false
      )
      @refresh_token = "rt_#{SecureRandom.uuid}"
      OauthRefreshToken.create!(refresh_attrs(token, tenant_id, now))
    rescue ActiveRecord::InvalidForeignKey
      raise ArgumentError, 'unknown clientId'
    end

    def refresh_attrs(token, tenant_id, now)
      {
        refresh_token: @refresh_token,
        access_token_id: token.id,
        client_id: @client_id,
        user_id: token.user_id,
        tenant_id: tenant_id,
        expires_at: now + 30.days,
        revoked: false
      }
    end