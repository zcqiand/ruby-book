  # @impl M00.F03.I03 (book anchor xr-know-012)
  def get_sys_role
    render_camel(role_dto(locate_role))
  end

  # 镜像：只应用 roleName/description（status 字段可空不应用）
  # @impl M00.F03.I04 (book anchor xr-know-012)
  def update_sys_role
    role = locate_role
    updates = params.permit(:roleName, :description).to_h
                    .transform_keys { |k| k.to_s.underscore }.compact
    role.update!(updates) if updates.any?
    render_camel(role_dto(role))
  end

  # @impl M00.F03.I05 (book anchor xr-know-012)
  def delete_sys_role
    role = locate_role
    SysRoleMenu.where(role_id: role.id).delete_all
    TenantMemberRole.where(role_id: role.id).delete_all
    role.destroy!
    head :no_content
  end