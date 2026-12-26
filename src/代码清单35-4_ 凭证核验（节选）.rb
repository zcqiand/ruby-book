    def verify_credentials
      user = SysUser.find_by(username: @username)
      raise ApplicationController::InvalidCredentials, 'invalid credentials' if user.nil?
      raise LockoutError if user.locked_until.present? && user.locked_until > Time.now

      return user if user.password_matches?(@password)

      register_failure(user)
      raise ApplicationController::InvalidCredentials, 'invalid credentials'
    end