# tag: admin-clients —— JWT 必需、无租户校验（admin 面 dev 无 scope 区分镜像）。
# 寻址一律 oauth_client.client_id 业务字符串，非行 UUID。
class AdminClientsController < ApplicationController
  include TenantGuard

  # @impl M04.F01.I01 (book anchor xr-know-012)
  def list_clients
    render_paginated(OauthClient.all) { |c| client_dto(c) }
  end