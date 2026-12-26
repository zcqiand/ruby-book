  def render_create(kind)
    render_camel(service.create(kind, current_tenant_id, request.request_parameters))
  end

  def render_update(kind)
    render_camel(
      service.update(kind, current_tenant_id, params[:code], request.request_parameters)
    )
  end

  def render_delete(kind)
    service.delete(kind, current_tenant_id, params[:code])
    head :no_content
  end