  # @impl M03.F01.I02 (book anchor xr-know-012)
  # @impl M03.F05.I02 (book anchor xr-know-012)
  # @impl M03.F06.I02 (book anchor xr-know-012)
  # @impl M03.F07.I02 (book anchor xr-know-012)
  # @impl M03.F08.I02 (book anchor xr-know-012)
  # @impl M03.F09.I01 (book anchor xr-know-012)
  def get_receipt
    render_camel(receipt_service.get(params[:id]))
  end