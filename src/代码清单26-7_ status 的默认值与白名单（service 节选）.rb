    def self.status_of(req)
      status = req['status']
      return DEFAULT_STATUS if status.nil?

      raise ArgumentError, "Unexpected value '#{status}'" unless STATUSES.include?(status)

      status
    end

    # ...（从略）

    private

    # ...（从略）

    def status_of(req)
      self.class.status_of(req)
    end