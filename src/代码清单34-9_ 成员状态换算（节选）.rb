    # tenant_member.status：1=active 2=invited 3=suspended 其余/null=disabled
    def member_status(v)
      { 1 => 'active', 2 => 'invited', 3 => 'suspended' }.fetch(v.to_i, 'disabled')
    end

    def member_status_code(str)
      { 'active' => 1, 'invited' => 2, 'suspended' => 3 }.fetch(str, 0)
    end