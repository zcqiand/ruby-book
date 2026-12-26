# frozen_string_literal: true

# M00.F01/F02 + M01.F04/F05 认证域（薄层）：claims 从 JwtGuard 取，业务在 Auth::AuthService。
# 匿名放行面（lab-springboot SecurityConfig 镜像）：login / native-login / refresh / sso/**；
# logout 与 me/menus/permissions/switch-tenant 均需 Bearer。
class AuthController < ApplicationController
  include JwtGuard

  skip_before_action :authenticate_jwt!, only: %i[login native_login refresh sso_authorize sso_callback]

  # @impl M00.F01.I01 (book anchor xr-know-012)
  def get_current_user
    render_camel(service.me(current_claims))
  end