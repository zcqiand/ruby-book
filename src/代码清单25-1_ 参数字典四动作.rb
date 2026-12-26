  # === parameters ===

  def list_parameters
    render_dict_envelope(service.list_parameters(params[:keyword], params[:sourceType]))
  end

  def create_parameter
    render_camel(service.create_parameter(request.request_parameters))
  end

  def update_parameter
    render_camel(service.update_parameter(params[:code], request.request_parameters))
  end

  def delete_parameter
    service.delete_parameter(params[:code])
    head :no_content
  end