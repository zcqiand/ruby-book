  def render_dict_list(kind)
    items = service.list(kind, current_tenant_id, params[:inspectionObjectCode], params[:keyword])
    page = params.fetch(:page, 1).to_i
    page_size = params.key?(:pageSize) ? params[:pageSize].to_i : items.size
    render_camel({ items: items, page: page, page_size: page_size, total: items.size })
  end