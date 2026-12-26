  # switch：tenant 存在 -> 404；member.status != 0（invited/suspended 可切）否则 404。
  # 新 JWT 换 tenant_id；refresh "saas-rt-..." 不落库（镜像 JwtIssuer.generateRefreshToken）
  # @impl M01.F03.I02 (book anchor xr-know-012)
  def switch_tenant
    tenant = Tenant.find_by(id: params[:tenant_id])
    raise ActiveRecord::RecordNotFound, 'tenant not found' if tenant.nil?

    member = TenantMember.find_by(user_id: current_user_id, tenant_id: tenant.id)
    raise ActiveRecord::RecordNotFound, 'membership not found' if member.nil? || member.status.zero?

    token = Auth::JwtVerifier.encode({ sub: current_user_id, tenant_id: tenant.id })
    render_camel({
                   access_token: token,
                   refresh_token: Family::RefreshTokens.ephemeral(current_user_id),
                   expires_at: Time.now + ENV.fetch('JWT_TTL_SECONDS').to_i,
                   tenant_id: tenant.id
                 })
  end