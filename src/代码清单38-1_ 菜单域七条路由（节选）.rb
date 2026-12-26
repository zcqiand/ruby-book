    # tag: client-menus
    get    '/clients/:client_id/menus',                 to: 'client_menus#list_sys_menus'
    post   '/clients/:client_id/menus',                 to: 'client_menus#create_sys_menu'
    get    '/clients/:client_id/menus/:menu_id',        to: 'client_menus#get_sys_menu'
    patch  '/clients/:client_id/menus/:menu_id',        to: 'client_menus#update_sys_menu'
    patch  '/clients/:client_id/menus/:menu_id/parent', to: 'client_menus#move_sys_menu'
    put    '/clients/:client_id/menus/:menu_id/reorder', to: 'client_menus#reorder_sys_menus'
    delete '/clients/:client_id/menus/:menu_id', to: 'client_menus#delete_sys_menu'