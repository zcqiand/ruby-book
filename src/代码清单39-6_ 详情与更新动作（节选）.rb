  # @impl M04.F01.I03 (book anchor xr-know-012)
  def get_client
    render_camel(client_dto(find_client))
  end

  # 镜像 springboot：只应用 clientName/redirectUris/scopes（其余字段忽略）
  # @impl M04.F01.I04 (book anchor xr-know-012)
  def update_client
    client = find_client
    body = params.permit(:clientName, :redirectUris, :scopes)
    updates = body.to_h.slice(:clientName, :redirectUris, :scopes)
                  .transform_keys { |k| k.to_s.underscore }
    client.update!(updates) if updates.any?
    render_camel(client_dto(client))
  end