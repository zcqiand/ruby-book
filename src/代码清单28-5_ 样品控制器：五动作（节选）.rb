# frozen_string_literal: true

# M03.F02/F03 样品（B3，6 端点）。tenant-scoped + receipt FK 校验
# （lab-springboot SampleController 镜像）。
class SamplesController < ApplicationController
  include JwtGuard
  include BusinessEnvelope

  # @impl M03.F03.I01 (book anchor xr-know-012)
  def list_samples
    render_business_envelope(service.list(receipt_id: query_param(:receiptId),
                                          keyword: query_param(:keyword)))
  end

  # ...（get_sample 详情 I02 :15、update_sample 更新 I04 :25，形制同前，从略）...

  # @impl M03.F03.I03 (book anchor xr-know-012)
  def create_sample
    render_camel(service.create(body_params))
  end

  # @impl M03.F03.I05 (book anchor xr-know-012)
  def delete_sample
    service.delete(params[:id])
    head :no_content
  end

  # ...（update_sample_ext 即第27章的 ext 补录 :31，从略）...

  private

  def service
    @service ||= Samples::SampleService.new(current_tenant_id)
  end
end