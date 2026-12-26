    # tag: tenant-role-menus
    get    '/tenants/:tenant_id/roles/:role_id/menus', to: 'tenant_role_menus#list_sys_role_menus'
    put    '/tenants/:tenant_id/roles/:role_id/menus', to: 'tenant_role_menus#set_sys_role_menus'
    delete '/tenants/:tenant_id/roles/:role_id/menus', to: 'tenant_role_menus#clear_sys_role_menus'

    # tag: tenant-roles
    get    '/tenants/:tenant_id/roles',        to: 'tenant_roles#list_sys_roles'
    post   '/tenants/:tenant_id/roles',        to: 'tenant_roles#create_sys_role'
    get    '/tenants/:tenant_id/roles/:role_id', to: 'tenant_roles#get_sys_role'
    patch  '/tenants/:tenant_id/roles/:role_id', to: 'tenant_roles#update_sys_role'
    delete '/tenants/:tenant_id/roles/:role_id', to: 'tenant_roles#delete_sys_role'