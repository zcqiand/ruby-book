  # @impl M01.F05.I01 (book anchor xr-know-012)
  def login
    render_camel(service.login(body))
  end