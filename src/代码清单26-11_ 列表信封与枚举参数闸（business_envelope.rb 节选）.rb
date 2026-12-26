  private

  # {items, page, pageSize, total} 信封；page/pageSize 仅 echo 不切片（参照实现实测）
  def render_business_envelope(items)
    page = params.include?(:page) ? params[:page].to_i : 1
    page_size = params.include?(:pageSize) ? params[:pageSize].to_i : 20
    render_camel({ items: items, page: page, page_size: page_size, total: items.size })
  end

  # query param 归一：缺省/空串 → nil（springboot null 语义）
  def query_param(name)
    value = params[name]
    value.nil? || value == '' ? nil : value
  end

  # JSON 请求体（HashWithIndifferentAccess；缺 body → {}）
  def body_params
    request.request_parameters
  end

  # springboot 枚举 query/body 参数反序列化镜像：未知值 → 400（IAE）
  def enum_param!(value, allowed)
    return nil if value.nil?

    raise ArgumentError, "Unexpected value '#{value}'" unless allowed.include?(value)

    value
  end
end