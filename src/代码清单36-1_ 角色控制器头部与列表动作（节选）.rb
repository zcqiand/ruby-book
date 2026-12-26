# frozen_string_literal: true

# tag: tenant-roles -- protected + TenantGuard。role.tenant_id != path tenantId -> 404
# （不泄露跨租户存在性）。
class TenantRolesController < ApplicationController
  include TenantGuard

  before_action :verify_path_tenant!

  # clientId 参数被忽略（镜像）
  # @impl M00.F03.I01 (book anchor xr-know-012)
  def list_sys_roles
    render_paginated(SysRole.where(tenant_id: params[:tenant_id])) { |r| role_dto(r) }
  end