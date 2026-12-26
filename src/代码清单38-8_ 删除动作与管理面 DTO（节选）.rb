  # deleteById 语义：不预查，恒 204
  # @impl M04.F04.I05 (book anchor xr-know-012)
  def delete_sys_menu
    SysMenu.where(id: params[:menu_id]).delete_all
    head :no_content
  end

  private

  def menu_dto(m)
    {
      id: m.id,
      client_id: m.client_id,
      parent_id: m.parent_id,
      title: m.title,
      type: Family::Dicts.menu_type(m.type),
      path: m.path,
      component: m.component,
      perms: m.perms,
      icon: m.icon,
      sort_order: m.sort_order,
      status: m.status,
      created_at: m.created_at
    }
  end