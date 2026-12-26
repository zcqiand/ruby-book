# tag: client-menus —— protected（非白名单路径）但无 TenantGuard（镜像）。
# get/update/delete 不校验 menu.client_id == path clientId（仅 findById，镜像）。
class ClientMenusController < ApplicationController
  include TenantGuard

  # 扁平列表（非树），parentId 零值 UUID 不转 null，无 updatedAt（镜像 DTO）
  # @impl M04.F04.I01 (book anchor xr-know-012)
  def list_sys_menus
    menus = SysMenu.where(client_id: params[:client_id]).order(:sort_order)
    render_camel(menus.map { |m| menu_dto(m) })
  end