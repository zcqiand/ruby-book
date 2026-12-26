  scope '/api', defaults: { format: :json } do
    # ……（原文 17—41 行为 auth 等其余路由，摘录省略）……

    # tag: catalog（字典四件套 brands/models/specs/grades，:code 是业务码）
    get    '/catalog/brands', to: 'catalog#list_brands'
    post   '/catalog/brands', to: 'catalog#create_brand'
    put    '/catalog/brands/:code', to: 'catalog#update_brand'
    delete '/catalog/brands/:code', to: 'catalog#delete_brand'
    get    '/catalog/grades', to: 'catalog#list_grades'
    post   '/catalog/grades', to: 'catalog#create_grade'
    put    '/catalog/grades/:code', to: 'catalog#update_grade'
    delete '/catalog/grades/:code', to: 'catalog#delete_grade'
    get    '/catalog/models', to: 'catalog#list_models'
    post   '/catalog/models', to: 'catalog#create_model'
    put    '/catalog/models/:code', to: 'catalog#update_model'
    delete '/catalog/models/:code', to: 'catalog#delete_model'
    get    '/catalog/specs', to: 'catalog#list_specs'
    post   '/catalog/specs', to: 'catalog#create_spec'
    put    '/catalog/specs/:code', to: 'catalog#update_spec'
    delete '/catalog/specs/:code', to: 'catalog#delete_spec'
    # ……（scope 的 end 与其后内容从略）……