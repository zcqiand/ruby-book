# frozen_string_literal: true

# tag: tenant-members -- protected + TenantGuard。寻址：path {userId} = sys_user.id，
# 经 (tenant_id, user_id) 找 member 行，寻不到 404。视图 status 读 member 行。
class TenantMembersController < ApplicationController
  include TenantGuard

  before_action :verify_path_tenant!

  # status query 过滤 DB 级（total=过滤后计数）；排序 createdAt DESC, id ASC；
  # member 无对应 user 行的条目被滤掉
  # @impl M00.F02.I01 (book anchor xr-know-012)
  def list_tenant_users
    scope = filtered_member_scope
    page, page_size = page_params
    total = scope.count
    render_camel({ items: member_items(scope, page, page_size), page: page, page_size: page_size, total: total })
  end