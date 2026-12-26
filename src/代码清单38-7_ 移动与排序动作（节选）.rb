  # body { parentId } 非空则改挂；200 = 菜单 DTO；不存在 404
  # @impl M04.F04.I07 (book anchor xr-know-012)
  def move_sys_menu
    menu = SysMenu.find(params[:menu_id])
    menu.update!(parent_id: params[:parentId]) if params[:parentId].present?
    render_camel(menu_dto(menu))
  end

  # body { orderedMenuIds }：取 indexOf(menuId)，>=0 写 sortOrder=idx（只改当前菜单一条）；
  # 响应 = 该 clientId 全量扁平列表；菜单不存在 404
  # @impl M04.F04.I06 (book anchor xr-know-012)
  def reorder_sys_menus
    menu = SysMenu.find(params[:menu_id])
    ordered = params[:orderedMenuIds]
    raise ArgumentError, 'orderedMenuIds: is required' unless ordered.is_a?(Array)

    idx = ordered.index(menu.id)
    menu.update!(sort_order: idx) if idx
    render_camel(
      SysMenu.where(client_id: params[:client_id]).order(:sort_order).map { |m| menu_dto(m) }
    )
  end