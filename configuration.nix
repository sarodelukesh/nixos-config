{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
      ./configModules/pkgs.nix
      ./configModules/bluetooth.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.

  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Kolkata";

  services.displayManager.ly.enable = true;
  services.upower.enable = true;

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  users.users.lukesh = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

  programs.firefox.enable = true;
  programs.hyprland.enable = true;
  # programs.umbriel.enable = true;

  nixpkgs.config.allowUnfree = true;
 
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "26.11"; # Did you read the comment?

}

