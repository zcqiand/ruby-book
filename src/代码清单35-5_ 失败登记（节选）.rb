    # @impl M01.F04.I02 (book anchor xr-know-012)
    def register_failure(user)
      attempts = user.failed_attempts.to_i + 1
      locked = attempts >= SysUser::LOCKOUT_THRESHOLD
      user.update!(
        failed_attempts: attempts,
        locked_until: (locked ? Time.now + SysUser::LOCKOUT_MINUTES.minutes : nil)
      )
    end