  # 租户缝：查询必须用它过滤（where(tenant_id: current_tenant_id)），禁全表泄露
  def current_tenant_id
    @auth_payload&.dig('tenant_id')
  end

  # 租户缝校验（springboot TenantGuard.verifyPathTenant 镜像）：
  # path tenantId 与 JWT tenant_id claim 不等 → 403 FORBIDDEN。
  def verify_path_tenant!
    return if params[:tenant_id].present? && params[:tenant_id] == current_tenant_id

    raise ApplicationController::AccessDenied, 'tenant mismatch'
  end