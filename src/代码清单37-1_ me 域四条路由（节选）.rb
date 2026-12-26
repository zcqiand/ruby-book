    # tag: me
    get  '/me',                        to: 'me#whoami'
    get  '/me/menus',                  to: 'me#get_my_menus'
    get  '/me/tenants',                to: 'me#list_my_tenants'
    post '/me/tenants/:tenant_id/switch', to: 'me#switch_tenant'