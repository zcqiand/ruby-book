    def exchange_code
      raise invalid('INVALID_REQUEST', 'code is required') if @code.blank?
      raise invalid('INVALID_REQUEST', 'redirectUri is required') if @redirect_uri.blank?

      row = consume_code_row
      issue(row.client_id, row.user_id, row.tenant_id, row.scope)
    end