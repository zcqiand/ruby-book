# tag: tenant-applications —— protected + TenantGuard（租户缝）。
class TenantApplicationsController < ApplicationController
  include TenantGuard

  before_action :verify_path_tenant!

  # @impl M00.F05.I01 (book anchor xr-know-012)
  def list_tenant_applications
    scope = TenantApplication.where(tenant_id: params[:tenant_id])
    render_paginated(scope) { |a| app_dto(a) }
  end

  # 未知 clientId -> 404（先查 oauth_client，非盲插）；expireTime 请求字段存在但不落库（镜像）
  # @impl M00.F05.I02 (book anchor xr-know-012)
  def subscribe_tenant_application
    OauthClient.find_by!(client_id: params[:clientId])
    raise ArgumentError, 'clientId: is required' if params[:clientId].blank?

    app = TenantApplication.create!(tenant_id: params[:tenant_id], client_id: params[:clientId], status: 1)
    render_camel(app_dto(app))
  end