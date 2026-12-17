{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;

    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12.0;
    };

    settings = {
      confirm_os_window_close = 0;

      initial_window_width = "100c";
      initial_window_height = "30c";

      window_padding_width = 2;
      hide_window_decorations = "no";

      background_opacity = "0.8";
      dynamic_background_opacity = "yes";

      scrollback_lines = 10000;
      wheel_scroll_multiplier = "3.0";

      cursor_shape = "underline";
      cursor_underline_thickness = 15;
      cursor_blink_interval = 0;
      cursor_shape_unfocused = "hollow";

      mouse_hide_wait = "3.0";
      copy_on_select = "yes";

      term = "xterm-256color";
      bold_is_bright = "yes";

      "map ctrl+0" = "change_font_size all 0";
      "map ctrl+l" = "clear_terminal to_cursor active";
    };

    extraConfig = ''
      # Цвета генерирует Noctalia v5.
      # Home Manager НЕ управляет этим файлом, чтобы не мешать динамической теме.
      include themes/noctalia.conf
    '';
  };
}
