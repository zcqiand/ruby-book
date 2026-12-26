    def session(user, tenant_id, tenants, saas_refresh_token = nil)
      access_token = @token_service.issue_access(user.id, tenant_id)
      refresh_token = @token_service.issue_refresh(user.id, saas_refresh_token || 'dev-placeholder')
      use_tenants = tenants || directory_tenants(user)
      { token: access_token, refreshToken: refresh_token, user: user_struct(user),
        tenants: use_tenants }
    end