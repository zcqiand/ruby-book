    # code 一次性消费：过期/redirect 不匹配也删行（重放 400）
    def consume_code_row
      row = OauthCode.find_by(code: @code)
      raise invalid('INVALID_GRANT', 'code 不存在或已被使用') if row.nil? || row.client_id != @client_id

      if row.expires_at <= Time.now
        row.delete
        raise invalid('INVALID_GRANT', 'expired code')
      end
      unless ActiveSupport::SecurityUtils.secure_compare(row.redirect_uri.to_s, @redirect_uri.to_s)
        row.delete
        raise invalid('INVALID_GRANT', 'redirectUri mismatch')
      end

      row.delete
      row
    end