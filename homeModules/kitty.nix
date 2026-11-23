{ config, pkgs, ... }: 

{
  programs.kitty = {
    enable = true;

    settings = {
      confirm_os_window_close = 0;
      font_size = 11.0;
      font_family = "JetBrainsMono Nerd Font Propo";
    };

    extraConfig = ''
    include themes/noctalia.conf
    '';
  };

}
