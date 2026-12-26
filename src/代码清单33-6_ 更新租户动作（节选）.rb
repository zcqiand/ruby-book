  # status 枚举 active|suspended -> 写库 1|0；读侧 status==1 ? 'active' : 'active' 是
  # springboot toDto 的忠实镜像（无 0 分支，suspended 不可见 —— 已知 quirk，勿修）
  # @impl M00.F01.I04 (book anchor xr-know-012)
  def update_tenant
    tenant = find_tenant
    updates = {}
    updates[:name] = params[:name] if params.key?(:name) && params[:name].present?
    if params.key?(:status) && params[:status].present?
      updates[:status] = params[:status] == 'active' ? 1 : 0
    end
    tenant.update!(updates) if updates.any?
    render_camel(tenant_dto(tenant))
  end