  def list_param_interfaces
    items = service.list(params[:keyword])
    page = params.fetch(:page, 1).to_i
    page_size = params.key?(:pageSize) ? params[:pageSize].to_i : items.size
    render_camel({ items: items, page: page, page_size: page_size, total: items.size })
  end

  # 路由表是 manifest 1:1 镜像（禁改序）：GET/DELETE /param-interfaces/links 被
  # 先声明的 `/:code` 抢匹配 —— 静态段 /links 在 controller 侧转发到 links action
  # （镜像 springboot 字面路径优先于 @PathVariable 模板的语义）。
  def get_param_interface
    return list_param_interface_links if params[:code] == 'links'

    render_camel(service.get(params[:code]))
  end

  def create_param_interface
    render_camel(service.create(request.request_parameters))
  end

  def update_param_interface
    render_camel(service.update(params[:code], request.request_parameters))
  end

  def delete_param_interface
    return unlink_param_interface if params[:code] == 'links'

    service.delete(params[:code])
    head :no_content
  end