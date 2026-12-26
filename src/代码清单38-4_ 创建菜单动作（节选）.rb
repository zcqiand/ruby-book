  # @impl M04.F04.I02 (book anchor xr-know-012)
  def create_sys_menu
    body = params.permit(:parentId, :title, :type, :path, :component, :perms, :icon, :sortOrder)
    raise ArgumentError, 'title: is required' if body[:title].blank?

    type_code = body[:type].present? ? Family::Dicts.menu_type_code(body[:type]) : 1
    menu = SysMenu.create!(
      client_id: params[:client_id],
      parent_id: body[:parentId].presence || SysMenu::ROOT_MENU_ID,
      title: body[:title],
      type: type_code,
      path: body[:path],
      component: body[:component],
      perms: body[:perms],
      icon: body[:icon],
      sort_order: body[:sortOrder].to_i,
      status: 1
    )
    render_camel(menu_dto(menu))
  end