  UUID_RE = /\A[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}\z/

  def bad_uuid_param
    %i[id tenant_id user_id role_id menu_id].filter_map do |key|
      v = params[key]
      v if v.present? && v !~ UUID_RE
    end.first
  end