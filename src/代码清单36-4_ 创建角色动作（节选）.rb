  # @impl M00.F03.I02 (book anchor xr-know-012)
  def create_sys_role
    %i[clientId roleCode roleName].each do |key|
      raise ArgumentError, "#{key}: is required" if params[key].blank?
    end

    role = SysRole.create!(
      tenant_id: params[:tenant_id],
      client_id: params[:clientId],
      role_code: params[:roleCode],
      role_name: params[:roleName],
      description: params[:description],
      is_preset: params[:isPreset].to_s == 'true',
      status: 1
    )
    render_camel(role_dto(role))
  end