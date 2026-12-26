  scope '/api', defaults: { format: :json } do
    # ……（仓内其余业务路由，此处从略；缩进保持仓库原样）……

    # tag: catalog（字典四件套 brands/models/specs/grades，:code 是业务码）
    get    '/catalog/models', to: 'catalog#list_models'

    # ……（其余路由从略）……
  end