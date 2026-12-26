# tag: me —— protected（JWT）。userId 取 JWT sub；防御分支无身份回空集（镜像）。
class MeController < ApplicationController
  include TenantGuard

# …（中略）…

  # clientId 参数被忽略（镜像）；active memberships 裸数组
  # @impl M01.F03.I01 (book anchor xr-know-012)
  def list_my_tenants
    members = TenantMember.where(user_id: current_user_id, status: 1).order(:created_at)
    render_camel(members.map { |m| Family::MemberViews.membership(m) })
  end