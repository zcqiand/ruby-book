  # @impl M00.F05.I03 (book anchor xr-know-012)
  def update_tenant_application
    app = find_app
    updates = {}
    updates[:status] = params[:status].to_i if params.key?(:status) && params[:status].present?
    updates[:expire_time] = params[:expireTime] if params.key?(:expireTime) && params[:expireTime].present?
    app.update!(updates) if updates.any?
    render_camel(app_dto(app))
  end

  # 行不存在也 204（ifPresent 静默，镜像）
  # @impl M00.F05.I04 (book anchor xr-know-012)
  def remove_tenant_application
    TenantApplication.where(tenant_id: params[:tenant_id], client_id: params[:client_id]).delete_all
    head :no_content
  end

  private

  def find_app
    TenantApplication.find_by!(tenant_id: params[:tenant_id], client_id: params[:client_id])
  end