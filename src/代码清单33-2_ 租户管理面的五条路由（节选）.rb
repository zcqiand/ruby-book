    # tag: admin-tenants（平台管理面，:id 是行 UUID）
    get    '/admin/tenants',      to: 'admin_tenants#list_tenants'
    post   '/admin/tenants',      to: 'admin_tenants#create_tenant'
    get    '/admin/tenants/:id',  to: 'admin_tenants#get_tenant'
    patch  '/admin/tenants/:id',  to: 'admin_tenants#update_tenant'
    delete '/admin/tenants/:id',  to: 'admin_tenants#delete_tenant'