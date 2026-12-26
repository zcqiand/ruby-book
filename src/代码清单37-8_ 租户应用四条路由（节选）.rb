    # tag: tenant-applications
    get    '/tenants/:tenant_id/applications',                to: 'tenant_applications#list_tenant_applications'
    post   '/tenants/:tenant_id/applications',                to: 'tenant_applications#subscribe_tenant_application'
    patch  '/tenants/:tenant_id/applications/:client_id',     to: 'tenant_applications#update_tenant_application'
    delete '/tenants/:tenant_id/applications/:client_id',     to: 'tenant_applications#remove_tenant_application'