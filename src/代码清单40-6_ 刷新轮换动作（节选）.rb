    # @impl M04.F03.I03 (book anchor xr-know-012)
    def rotate_refresh
      raise invalid('INVALID_REQUEST', 'refreshToken is required') if @refresh_token.blank?

      row = OauthRefreshToken.find_by(refresh_token: @refresh_token)
      raise invalid('INVALID_GRANT', 'refresh token 不存在') if row.nil?
      raise invalid('INVALID_GRANT', 'revoked refresh_token') if row.revoked

      scope = OauthAccessToken.find_by(id: row.access_token_id)&.scope
      row.update!(revoked: true)
      issue(row.client_id, row.user_id, row.tenant_id, scope)
    end