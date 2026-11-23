
{ config, pkgs, ... }:

{
  gtk = {
    enable = true;
    iconTheme = {
    name = "Papirus-Dark"; 
    package = pkgs.papirus-icon-theme;
  };

    gtk3.enable = true;
    gtk4.enable = true;
  };

   xdg.configFile = {
    "gtk-3.0/gtk.css".text = ''
      @import url("noctalia.css");
    '';

    "gtk-4.0/gtk.css".text = ''
      @import url("noctalia.css");
    '';
  };

  home.packages = with pkgs; [
    adw-gtk3
    nwg-look
  ];
}

