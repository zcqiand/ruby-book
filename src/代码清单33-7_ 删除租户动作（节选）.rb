  # 行不存在也 204（不预查，镜像）
  # @impl M00.F01.I05 (book anchor xr-know-012)
  def delete_tenant
    Tenant.where(id: params[:id]).delete_all
    head :no_content
  end