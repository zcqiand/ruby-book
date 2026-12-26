    def member_status_code(str)
      { 'active' => 1, 'invited' => 2, 'suspended' => 3 }.fetch(str, 0)
    end