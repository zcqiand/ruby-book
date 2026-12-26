  # body { roleIds }：先全删再插；只接受本租户 sys_role 的 roleId，外来/未知静默忽略
  # @impl M01.F02.I01 (book anchor xr-know-012)
  def assign_tenant_member_roles
    member, user = locate_member
    role_ids = params[:roleIds].is_a?(Array) ? params[:roleIds] : []
    valid_ids = SysRole.where(tenant_id: params[:tenant_id], id: role_ids).pluck(:id)
    TenantMemberRole.where(member_id: member.id).delete_all
    valid_ids.each { |rid| TenantMemberRole.create!(member_id: member.id, role_id: rid) }
    render_camel(Family::MemberViews.flat_user_view(member, user))
  end