  # 双写：member.status 与 sys_user.status 同值（家族口径）
  # @impl M00.F02.I08 (book anchor xr-know-012)
  def change_tenant_user_status
    member, user = locate_member
    status_code = Family::Dicts.member_status_code(params.require(:status))
    member.update!(status: status_code)
    user.update!(status: status_code)
    render_camel(Family::MemberViews.flat_user_view(member, user))
  end