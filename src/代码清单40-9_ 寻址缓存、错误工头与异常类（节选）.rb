    def client_row
      @client_row ||= OauthClient.find_by(client_id: @client_id)
    end

    def invalid(code, message)
      TokenError.new(code, message)
    end

    # token 端点错误码走 body {code: INVALID_*}（springboot 直接 ResponseEntity 的镜像）
    class TokenError < StandardError
      attr_reader :code

      def initialize(code, message)
        super(message)
        @code = code
      end
    end