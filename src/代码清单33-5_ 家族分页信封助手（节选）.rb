  # 家族分页信封 { items, page, pageSize, total }，page=0/pageSize=20 缺省（contract-test 约定）
  def render_paginated(scope, &)
    page, page_size = page_params
    total = scope.count
    items = scope.limit(page_size).offset(page * page_size).map(&)
    render_camel({ items: items, page: page, page_size: page_size, total: total })
  end