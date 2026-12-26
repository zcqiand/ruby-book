  rescue_from ActiveRecord::RecordNotFound do |e|
    # 镜像 springboot UUID.fromString：路径段声称是 uuid 但格式非法 -> 400（IAE 语义），
    # 合法格式但查无 -> 404
    if bad_uuid_param
      render_error(:bad_request, 'BAD_REQUEST', "malformed uuid: #{bad_uuid_param}")
    else
      render_error(:not_found, 'NOT_FOUND', e.message || 'resource not found')
    end
  end

  # ...（其余 rescue 组与渲染方法从略）

  UUID_RE = /\A[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}\z/

  def bad_uuid_param
    %i[id tenant_id user_id role_id menu_id].filter_map do |key|
      v = params[key]
      v if v.present? && v !~ UUID_RE
    end.first
  end