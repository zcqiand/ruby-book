    private

    def build_tree(rows)
      by_id = rows.index_by(&:id)
      nodes = rows.to_h { |m| [m, node_for(m)] }
      roots = []
      rows.each do |m|
        parent = m.parent_id == ROOT_ID ? nil : by_id[m.parent_id]
        if parent.nil?
          roots << nodes[m]
        else
          nodes[parent][:children] << nodes[m]
        end
      end
      roots.sort_by { |n| n[:sort_order] || 0 }
    end

    def node_for(m)
      {
        id: m.id,
        client_id: m.client_id,
        parent_id: m.parent_id == ROOT_ID ? nil : m.parent_id,
        title: m.title,
        type: Family::Dicts.menu_type(m.type),
        path: m.path,
        component: m.component,
        perms: m.perms,
        icon: m.icon,
        sort_order: m.sort_order,
        children: []
      }
    end
  end
end