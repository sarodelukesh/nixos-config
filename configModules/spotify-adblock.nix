{ config, inputs, pkgs, ... }: {

  let 
    system = "x86_64-linux";
  in {
    imports = [
      inputs.spotify-adblock.homeManagerModules.${system}.spotify-adblock
    ];
  }

  programs.spotify-adblock = {
    enable = true;
    package = inputs.spotify-adblock.default; # do this until it gets merged
    autostart = true;
  };

}
