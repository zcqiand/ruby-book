  def list_specs
    render_dict_list(:spec)
  end

  def create_spec
    render_create(:spec)
  end

  def update_spec
    render_update(:spec)
  end

  def delete_spec
    render_delete(:spec)
  end