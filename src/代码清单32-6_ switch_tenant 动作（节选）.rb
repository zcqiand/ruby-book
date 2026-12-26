  # @impl M00.F02.I01 (book anchor xr-know-012)
  def switch_tenant
    render_camel(service.switch_tenant(current_claims, body))
  end