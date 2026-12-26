  # @impl M04.F04.I03 (book anchor xr-know-012)
  def get_sys_menu
    render_camel(menu_dto(SysMenu.find(params[:menu_id])))
  end

  # 镜像 springboot：只应用 title/path/component/perms/icon/sortOrder（忽略 parentId/type/status）
  # @impl M04.F04.I04 (book anchor xr-know-012)
  def update_sys_menu
    menu = SysMenu.find(params[:menu_id])
    updates = params.permit(:title, :path, :component, :perms, :icon, :sortOrder)
                    .to_h.transform_keys { |k| k.to_s.underscore }
                    .compact
    menu.update!(updates) if updates.any?
    render_camel(menu_dto(menu))
  end