  # === specialties ===

  def list_specialties
    render_dict_envelope(service.list_specialties(params[:keyword]))
  end

  def create_specialty
    render_camel(service.create_specialty(request.request_parameters))
  end

  def update_specialty
    render_camel(service.update_specialty(params[:code], request.request_parameters))
  end

  def delete_specialty
    service.delete_specialty(params[:code])
    head :no_content
  end

  # === objects ===

  def list_objects
    render_dict_envelope(service.list_objects(params[:keyword],
                                              params[:inspectionSpecialtyCode]))
  end

  def create_object
    render_camel(service.create_object(request.request_parameters))
  end

  def update_object
    render_camel(service.update_object(params[:code], request.request_parameters))
  end

  def delete_object
    service.delete_object(params[:code])
    head :no_content
  end