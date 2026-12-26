  # @impl M00.F02.I03 (book anchor xr-know-012)
  def get_tenant_user
    member, user = locate_member
    render_camel(Family::MemberViews.flat_user_view(member, user))
  end

  def locate_member
    member = TenantMember.find_by!(tenant_id: params[:tenant_id], user_id: params[:user_id])
    user = SysUser.find_by(id: member.user_id)
    raise ActiveRecord::RecordNotFound, 'member user missing' if user.nil?

    [member, user]
  end