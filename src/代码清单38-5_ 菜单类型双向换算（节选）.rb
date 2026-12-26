    def menu_type(v)
      { 1 => 'directory', 2 => 'menu', 3 => 'button' }.fetch(v.to_i, 'menu')
    end

    def menu_type_code(str)
      { 'directory' => 1, 'menu' => 2, 'button' => 3 }.fetch(str) do
        raise ArgumentError, 'type: must be one of directory/menu/button'
      end
    end