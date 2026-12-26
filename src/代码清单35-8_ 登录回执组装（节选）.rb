    def login_payload(user, tenant_id)
      {
        user: { id: user.id, username: user.username, email: user.email },
        user_id: user.id,
        current_tenant_id: tenant_id,
        access_token: access_token(user, tenant_id),
        refresh_token: @refresh_token,
        token_type: 'Bearer',
        expires_in: ENV.fetch('JWT_TTL_SECONDS').to_i,
        client_id: @client_id,
        available_tenants: available_tenants(user)
      }
    end