{ ... }:

{
  services.dunst = {
    enable = true;
    settings = {
      global = {
        font = "JetBrainsMono Nerd Font 10";
        origin = "top-right";
        # Inside dwm's gaps, below the bar
        offset = "(30, 34)";
        width = 350;
        gap_size = 10;
        padding = 10;
        horizontal_padding = 10;
        frame_width = 2;
        corner_radius = 0;
        separator_height = 0;
        progress_bar_frame_width = 0;
        highlight = "#3daeb1";
        mouse_left_click = "close_current";
        mouse_middle_click = "do_action, close_current";
        mouse_right_click = "close_all";
      };
      urgency_low = {
        background = "#0d1b2e";
        foreground = "#9aabc9";
        frame_color = "#1b3454";
        timeout = 5;
      };
      urgency_normal = {
        background = "#0d1b2e";
        foreground = "#cbd6ea";
        frame_color = "#3daeb1";
        timeout = 5;
      };
      urgency_critical = {
        background = "#0d1b2e";
        foreground = "#eef3fb";
        frame_color = "#e07a8f";
        timeout = 0;
      };
    };
  };
}
