{ config, pkgs, ... }: 

{ 
    imports = [
      ./homeModules/kitty.nix
      ./homeModules/neovim/neovim.nix
      ./homeModules/gtk.nix
      ./homeModules/cursor.nix
    ];
    home.username = "lukesh";
    home.homeDirectory = "/home/lukesh";
    home.stateVersion = "26.05";
    programs.bash = {
      enable = true;
      shellAliases = {
        conf = "sudo vim /etc/nixos/configuration.nix";
	hypr = "nvim ~/nixos/config/hypr/hyprland.lua";
	pkgs = "nvim ~/nixos/configModules/pkgs.nix";
      };
    };

    programs.git = {
      enable = true;
      settings.user = {
        name = "sarodelukesh";
        email = "sarodelukesh123@gmail.com";
      };
    };


    xdg.configFile."hypr" = {
      source = config.lib.file.mkOutOfStoreSymlink "/home/lukesh/nixos/config/hypr";
      recursive = true;
    };

    home.packages = with pkgs; [
        ripgrep
    ];

}
