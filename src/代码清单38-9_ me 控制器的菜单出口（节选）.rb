  def get_my_menus
    render_camel(Me::MenuTree.new(current_user_id).call)
  end