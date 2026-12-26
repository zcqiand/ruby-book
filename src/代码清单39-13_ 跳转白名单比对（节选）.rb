    private

    def client
      @client ||= OauthClient.find_by(client_id: @client_id)
    end

    def redirect_allowed?
      return false if @redirect_uri.blank?

      client.redirect_uris.to_s.split(',').map(&:strip).any? do |allowed|
        @redirect_uri == allowed || (@redirect_uri.start_with?(allowed) && @redirect_uri[allowed.length] == '?')
      end
    end
  end
end