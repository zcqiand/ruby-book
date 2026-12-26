    # tag: contracts
    get    '/contracts',      to: 'contracts#list_contracts'
    post   '/contracts',      to: 'contracts#create_contract'
    get    '/contracts/:id',  to: 'contracts#get_contract'
    put    '/contracts/:id',  to: 'contracts#update_contract'
    delete '/contracts/:id',  to: 'contracts#delete_contract'