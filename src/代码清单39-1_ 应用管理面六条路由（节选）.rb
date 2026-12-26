    # tag: admin-clients（平台管理面，:clientId 是 oauth_client.client_id 字符串）
    get    '/admin/clients',              to: 'admin_clients#list_clients'
    post   '/admin/clients',              to: 'admin_clients#create_client'
    get    '/admin/clients/:client_id',   to: 'admin_clients#get_client'
    patch  '/admin/clients/:client_id',   to: 'admin_clients#update_client'
    patch  '/admin/clients/:client_id/status', to: 'admin_clients#set_client_status'
    delete '/admin/clients/:client_id', to: 'admin_clients#delete_client'