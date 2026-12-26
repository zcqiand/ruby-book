  # ── 7 个 act 端点：共享 body {ids[], action, operator, reason?}，stage 由路径定 ──
  # @impl M03.F01.I08 (book anchor xr-know-012)
  def act_flow_receiving
    act_flow('receiving')
  end

  # @impl M03.F02.I05 (book anchor xr-know-012)
  def act_flow_assigning
    act_flow('task_assignment')
  end

  # @impl M03.F03.I12 (book anchor xr-know-012)
  def act_flow_data_entry
    act_flow('data_entry')
  end

  # ...（review、approval、issuance、archived 四站同款，从略）...

  private

  def act_flow(stage)
    flow_service = Receipts::ReportFlowService.new(receipt_service)
    render_camel(flow_service.act(stage, body_params))
  end