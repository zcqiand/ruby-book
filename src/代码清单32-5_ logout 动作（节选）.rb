  # @impl M01.F05.I05 (book anchor xr-know-012)
  def logout
    service.logout(body)
    head :no_content
  end