    # tag: tenant-members
    get    '/tenants/:tenant_id/members',                    to: 'tenant_members#list_tenant_users'
    post   '/tenants/:tenant_id/members',                    to: 'tenant_members#create_tenant_user'
    post   '/tenants/:tenant_id/members/invitations',        to: 'tenant_members#invite_tenant_user'
    get    '/tenants/:tenant_id/members/:user_id',           to: 'tenant_members#get_tenant_user'
    patch  '/tenants/:tenant_id/members/:user_id',           to: 'tenant_members#update_tenant_user'
    patch  '/tenants/:tenant_id/members/:user_id/status',    to: 'tenant_members#change_tenant_user_status'
    put    '/tenants/:tenant_id/members/:user_id/roles',     to: 'tenant_members#assign_tenant_member_roles'
    delete '/tenants/:tenant_id/members/:user_id',           to: 'tenant_members#delete_tenant_user'