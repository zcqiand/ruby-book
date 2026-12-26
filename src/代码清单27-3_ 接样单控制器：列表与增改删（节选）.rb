# frozen_string_literal: true

# M03.F01/F02/F05-F09 接样单（B3）：CRUD + history + 任务分配 + 7 阶段全 act 模式
# （lab-springboot SampleReceiptController 镜像，2026-09-17 收敛版 7 act op）。
class ReceiptsController < ApplicationController
  include JwtGuard
  include BusinessEnvelope

  # @impl M03.F01.I01 (book anchor xr-know-012)
  def list_receipts
    render_business_envelope(receipt_service.list(
                               contract_id: query_param(:contractId),
                               flow_status: enum_param!(query_param(:flowStatus),
                                                        Receipts::SampleReceiptService::FLOW_STATUSES),
                               keyword: query_param(:keyword),
                               filter: query_param(:filter)
                             ))
  end

  # ...（get_receipt 在 27.6 展开，此处从略）...

  # @impl M03.F01.I03 (book anchor xr-know-012)
  def create_receipt
    render_camel(receipt_service.create(body_params))
  end

  # @impl M03.F01.I04 (book anchor xr-know-012)
  def update_receipt
    render_camel(receipt_service.update(params[:id], body_params))
  end

  # @impl M03.F01.I05 (book anchor xr-know-012)
  def delete_receipt
    receipt_service.delete(params[:id])
    head :no_content
  end

  # ...（get_receipt_history、任务分配与 7 个 act 端点从略）...