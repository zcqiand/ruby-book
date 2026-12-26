    # tag: param-interfaces
    get    '/param-interfaces', to: 'param_interfaces#list_param_interfaces'
    post   '/param-interfaces', to: 'param_interfaces#create_param_interface'
    get    '/param-interfaces/:code', to: 'param_interfaces#get_param_interface'
    put    '/param-interfaces/:code', to: 'param_interfaces#update_param_interface'
    delete '/param-interfaces/:code', to: 'param_interfaces#delete_param_interface'
    post   '/param-interfaces/links', to: 'param_interfaces#link_param_interface'
    delete '/param-interfaces/links', to: 'param_interfaces#unlink_param_interface'
    get    '/param-interfaces/links', to: 'param_interfaces#list_param_interface_links'