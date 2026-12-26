# /me/menus 装配（springboot MeController.getMyMenus 镜像）：
# member(user, 全量) -> member_role -> role_menu -> sys_menu -> 按 clientId 分组建树。
# EffectiveMenuNode：根 parentId 零值 UUID -> nil；孤儿（parent 不在授权集）提升为 root；
# 仅根层按 sortOrder 升序，子层不再排序。
module Me
  class MenuTree
    ROOT_ID = SysMenu::ROOT_MENU_ID

    def initialize(user_id)
      @user_id = user_id
    end

    # @impl M04.F04.I08 (book anchor xr-know-012)
    def call
      member_ids = TenantMember.where(user_id: @user_id).pluck(:id)
      return {} if member_ids.empty?

      role_ids = TenantMemberRole.where(member_id: member_ids).pluck(:role_id)
      return {} if role_ids.empty?

      menu_ids = SysRoleMenu.where(role_id: role_ids).pluck(:menu_id).uniq
      return {} if menu_ids.empty?

      menus = SysMenu.where(id: menu_ids)
      menus.group_by(&:client_id).transform_values { |rows| build_tree(rows) }
    end