# frozen_string_literal: true

# tag: tenant-role-menus -- protected + TenantGuard。
# 聚合视图 RoleMenuGrant：{ roleId, tenantId, menuIds(升序), updatedAt(=sys_role.updated_at) }。
# @impl M00.F04.I01 (book anchor xr-know-012)
class TenantRoleMenusController < ApplicationController
  include TenantGuard

  before_action :verify_path_tenant!

  # clientId 参数被忽略（镜像）
  def list_sys_role_menus
    role = locate_role
    render_camel({
                   role_id: role.id,
                   tenant_id: params[:tenant_id],
                   menu_ids: SysRoleMenu.where(role_id: role.id).order(:menu_id).pluck(:menu_id),
                   updated_at: role.updated_at
                 })
  end