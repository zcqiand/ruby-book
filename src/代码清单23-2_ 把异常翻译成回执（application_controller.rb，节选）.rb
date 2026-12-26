  rescue_from ArgumentError do |e|
    render_error(:bad_request, 'BAD_REQUEST', e.message || 'invalid argument')
  end

  # ……（其余异常各有翻译，此处从略）……

  def render_error(status, code, message)
    render json: { code: code, message: message }, status: status
  end