  # 应用层默认：validity 缺省/<=0 -> 3600/86400（不是 DB DEFAULT 7200/2592000，镜像）；
  # 创建类端点 200 非 201（家族口径）
  # @impl M04.F01.I02 (book anchor xr-know-012)
  def create_client
    attrs = create_attrs
    client = OauthClient.new(
      client_id: attrs[:client_id],
      client_name: attrs[:client_name],
      client_secret: attrs[:client_secret],
      grant_types: attrs[:grant_types],
      redirect_uris: attrs[:redirect_uris],
      scopes: attrs[:scopes],
      access_token_validity: positive_or(attrs[:access_token_validity], 3600),
      refresh_token_validity: positive_or(attrs[:refresh_token_validity], 86_400),
      auto_approve: attrs[:auto_approve].to_s == 'true',
      status: 1
    )
    client.save!
    render_camel(client_dto(client))
  end