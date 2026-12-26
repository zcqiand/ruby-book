  # @impl M00.F02.I02 (book anchor xr-know-012)
  def create_tenant_user
    body = params.permit(:username, :password, :email, :mobile)
    %i[username password email].each do |key|
      raise ArgumentError, "#{key}: is required" if body[key].blank?
    end
    # 镜像 CreateSysUserRequest.password @Size(min=8, max=256)（shared 契约
    # minLength/maxLength；springboot MethodArgumentNotValidException → 400 同语义）
    if body[:password].length < 8 || body[:password].length > 256
      raise ArgumentError,
            'password: size must be between 8 and 256'
    end

    user = SysUser.create!(
      username: body[:username], password: "plain:#{body[:password]}",
      email: body[:email], mobile: body[:mobile], status: 1, failed_attempts: 0
    )
    member = TenantMember.create!(
      tenant_id: params[:tenant_id], user_id: user.id,
      member_name: body[:username], is_owner: false, status: 1
    )
    render_camel(Family::MemberViews.flat_user_view(member, user))
  end