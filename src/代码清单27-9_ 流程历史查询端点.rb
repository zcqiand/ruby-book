  # M03.F01.I06 流程历史（jsonb → List<FlowHistoryEntry>）
  # @impl M03.F01.I06 (book anchor xr-know-012)
  def get_receipt_history
    render_camel(receipt_service.history(params[:id]))
  end