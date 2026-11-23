{ pkgs, ... }:

# let
#   nixTheme = pkgs.callPackage ./solarized-kyoto.nix {};
# in
{
  programs.neovim = {
    enable = true;
    # plugins = [ nixTheme ];
    initLua = ''
      require("matugen").setup()
    '';
    plugins = with pkgs.vimPlugins; [
      base16-nvim
    ];
  };
}

