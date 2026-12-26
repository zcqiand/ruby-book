    def login(body)
      username = body[:username].to_s.strip
      password = body[:password].to_s
      raise ArgumentError, 'username and password are required' if username.empty? || password.empty?
      unless @directory.check_password?(username, password)
        raise ApplicationController::InvalidCredentials, 'Invalid username or password'
      end

      user = @directory.find_by_username(username)
      raise ApplicationController::InvalidCredentials, 'unknown user' unless user

      # 密码登录的 dev 用户无 saas 身份 → 服务账号拉菜单快照；失败不阻塞登录
      cache_menus_with_service_account(user.id)
      session(user, nil, nil)
    end