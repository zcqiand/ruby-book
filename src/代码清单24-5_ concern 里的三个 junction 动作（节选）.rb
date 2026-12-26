  def link_object_standard
    junction.link_object_standard(request.request_parameters)
    head :no_content
  end

  def unlink_object_standard
    body = request.request_parameters
    junction.unlink_object_standard(body['inspectionObjectCode'],
                                    body['inspectionStandardCode'], body['role'])
    head :no_content
  end

  def list_object_standard_links
    render_junction_envelope(
      junction.list_object_standard_links(params[:inspectionObjectCode], params[:role])
    )
  end