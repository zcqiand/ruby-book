    def switch_tenant(claims, body)
      user = resolve_user(claims)
      tenant_id = body[:tenantId].to_s
      target = @directory.find_by_tenant_id(tenant_id)
      raise ActiveRecord::RecordNotFound, 'Tenant not found' unless target

      session(user, target.tenant_id, nil)
    end