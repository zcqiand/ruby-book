# frozen_string_literal: true

# M03.F03 检测记录（B9.3，6 端点）。tenant 收口走 JWT claim
# （lab-springboot TestRecordController 镜像）。
class TestRecordsController < ApplicationController
  include JwtGuard
  include BusinessEnvelope

  # @impl M03.F03.I06 (book anchor xr-know-012)
  def list_test_records
    render_business_envelope(service.list(sample_id: query_param(:sampleId)))
  end

  # ...（get_test_record 详情 I07 :14，形制同前，从略）...

  # @impl M03.F03.I08 (book anchor xr-know-012)
  def create_test_record
    render_camel(service.create(body_params))
  end

  # ...（update_test_record 更新 I09 :24，形制同前，从略）...

  # M03.F03 人工改判 verdict
  # @impl M03.F03.I11 (book anchor xr-know-012)
  def set_verdict
    render_camel(service.set_verdict(params[:id], body_params['verdict']))
  end

  # ...（delete_test_record 删除 I10 :35，形制同前，从略）...

  private

  def service
    @service ||= TestRecords::TestRecordService.new(current_tenant_id)
  end
end