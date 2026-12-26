    # @impl M04.F03.I02 (book anchor xr-know-012)
    def call
      raise invalid('INVALID_CLIENT', 'unknown clientId') if client_row.nil?

      case @grant_type
      when 'authorization_code' then exchange_code
      when 'refresh_token' then rotate_refresh
      else raise invalid('UNSUPPORTED_GRANT_TYPE', "unsupported grantType #{@grant_type}")
      end
    end