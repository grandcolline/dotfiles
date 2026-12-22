function fish_mode_prompt
  if test "$fish_key_bindings" = "fish_vi_key_bindings"
    or test "$fish_key_bindings" = "fish_hybrid_key_bindings"
    switch $fish_bind_mode
        case default
        set_color -b 'b294bb' # purple
        set_color 'FFFFFF'
        echo -n "[N]"
      case insert
        set_color -b 'b5bd68' # green
        set_color 'FFFFFF'
        echo -n "[I]"
      case replace_one
        set_color -b 'c5c8c6' # white
        set_color 'FFFFFF'
        echo -n "[R]"
      case visual
        set_color -b '#d787af'
        set_color 'FFFFFF'
        echo -n "[V]"
    end
    set_color -b normal
    set_color normal
    end
end

