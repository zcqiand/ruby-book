  # invitations：email 空 -> 400；建真 sys_user（username=email, password 为空串, status=2）；
  # member status=1(active)；响应嵌套视图
  # @impl M00.F02.I06 (book anchor xr-know-012)
  def invite_tenant_user
    email = params[:email].to_s.strip
    raise ArgumentError, 'email: is required' if email.empty?

    user = SysUser.create!(username: email, password: '', email: email, status: 2, failed_attempts: 0)
    member = TenantMember.create!(
      tenant_id: params[:tenant_id], user_id: user.id,
      member_name: email, is_owner: false, status: 1
    )
    render_camel(Family::MemberViews.nested_view(member, user))
  end