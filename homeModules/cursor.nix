{ pkgs, ... }: {
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice"; 
    size = 24;
  };
  # environment.sessionVariables = {
  #   HYPRCURSOR_THEME = "Bibata-Modern-Ice";
  #   XCURSOR_THEME = "Bibata-Modern-Ice";
  # };
}

