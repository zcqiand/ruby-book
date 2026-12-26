  # body { status } 可空，null 则不变（镜像）
  # @impl M04.F02.I01 (book anchor xr-know-012)
  def set_client_status
    client = find_client
    client.update!(status: params[:status].to_i) if params.key?(:status) && params[:status].present?
    render_camel(client_dto(client))
  end

  # @impl M04.F01.I05 (book anchor xr-know-012)
  def delete_client
    find_client.destroy!
    head :no_content
  end