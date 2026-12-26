  private

  def find_client
    OauthClient.find_by!(client_id: params[:client_id])
  end

  def client_dto(c)
    {
      id: c.id,
      client_id: c.client_id,
      client_name: c.client_name,
      grant_types: c.grant_types,
      redirect_uris: c.redirect_uris,
      scopes: c.scopes,
      access_token_validity: c.access_token_validity,
      refresh_token_validity: c.refresh_token_validity,
      auto_approve: c.auto_approve,
      status: c.status,
      created_at: c.created_at,
      updated_at: c.updated_at
    }
  end

  def create_attrs
    params.permit(:clientId, :clientName, :clientSecret, :grantTypes, :redirectUris,
                  :scopes, :accessTokenValidity, :refreshTokenValidity, :autoApprove)
          .to_h.transform_keys { |k| k.to_s.underscore }.symbolize_keys
  end

  def positive_or(value, default)
    v = value.to_i
    v.positive? ? v : default
  end