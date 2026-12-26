# frozen_string_literal: true

# tag: admin-tenants —— JWT 必需、无租户校验。
class AdminTenantsController < ApplicationController
  include TenantGuard

  # @impl M00.F01.I01 (book anchor xr-know-012)
  def list_tenants
    render_paginated(Tenant.all) { |t| tenant_dto(t) }
  end

  # @impl M00.F01.I02 (book anchor xr-know-012)
  def create_tenant
    raise ArgumentError, 'tenantKey: is required' if params[:tenantKey].blank?
    raise ArgumentError, 'name: is required' if params[:name].blank?

    tenant = Tenant.create!(tenant_key: params[:tenantKey], name: params[:name], status: 1)
    render_camel(tenant_dto(tenant))
  end

  # @impl M00.F01.I03 (book anchor xr-know-012)
  def get_tenant
    render_camel(tenant_dto(find_tenant))
  end