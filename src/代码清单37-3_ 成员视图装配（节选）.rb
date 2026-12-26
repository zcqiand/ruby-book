    # TenantMembership：login.availableTenants / me.tenants / me.memberships 通用项
    def membership(member)
      {
        id: member.id,
        user_id: member.user_id,
        tenant_id: member.tenant_id,
        role_ids: role_ids(member.id),
        status: Dicts.member_status(member.status),
        joined_at: member.created_at
      }
    end