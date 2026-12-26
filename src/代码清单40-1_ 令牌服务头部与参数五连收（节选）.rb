# frozen_string_literal: true

# OAuth token 双 grant（springboot OauthController.token 镜像）：
# - authorization_code：code 一次性消费（交换/过期/redirect 不匹配均删行，重放 400）
#   code 绑 clientId；redirectUri 与 authorize 存库值逐字相等
# - refresh_token：revoked -> 400；rotate（旧行标 revoked，新行 client_id 沿用旧行，
#   scope 继承 access token 行）
module Oauth
  class TokenService
    def initialize(params)
      @grant_type = params[:grantType]
      @client_id = params[:clientId]
      @code = params[:code]
      @refresh_token = params[:refreshToken]
      @redirect_uri = params[:redirectUri]
    end