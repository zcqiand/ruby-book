  # 镜像：契约已删 status 字段（状态唯一通道是 /status 端点）；只更新 user 行 email/mobile
  # @impl M00.F02.I04 (book anchor xr-know-012)
  def update_tenant_user
    member, user = locate_member
    updates = params.permit(:email, :mobile).to_h.compact
    user.update!(updates) if updates.any?
    render_camel(Family::MemberViews.flat_user_view(member, user))
  end

  # 删 member_role 绑定 + member 行；user 行不删；204
  # @impl M00.F02.I05 (book anchor xr-know-012)
  def delete_tenant_user
    member, = locate_member
    TenantMemberRole.where(member_id: member.id).delete_all
    member.destroy!
    head :no_content
  end