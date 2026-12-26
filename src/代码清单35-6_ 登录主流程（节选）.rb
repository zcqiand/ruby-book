    # @impl M01.F04.I01 (book anchor xr-know-012)
    def call
      user = verify_credentials
      user.update!(failed_attempts: 0, locked_until: nil)
      # 租户先解析（镜像 springboot AuthController.login 顺序：tenant check → persist 内验 clientId）
      tenant_id = current_tenant_id(user)
      raise ArgumentError, 'unknown clientId' if OauthClient.find_by(client_id: @client_id).nil?

      persist_token_pair(user, tenant_id)
      login_payload(user, tenant_id)
    end