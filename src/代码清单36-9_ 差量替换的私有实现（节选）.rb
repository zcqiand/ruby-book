  private

  # 差量实现镜像：锁 role 行 -> 删不在集合的 -> 插缺失（幂等）-> touch role
  def replace_grants(role, requested)
    ActiveRecord::Base.transaction do
      locked = SysRole.lock.find(role.id)
      if requested.empty?
        SysRoleMenu.where(role_id: locked.id).delete_all
      else
        SysRoleMenu.where(role_id: locked.id).where.not(menu_id: requested).delete_all
        requested.each { |menu_id| SysRoleMenu.find_or_create_by!(role_id: locked.id, menu_id: menu_id) }
      end
      locked.touch
    end
  end