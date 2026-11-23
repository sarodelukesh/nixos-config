{ config, lib, pkgs, inputs, ... }:

{

hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true; # Shows connected device battery levels on supported adapters
      };
    };
  };

  # Optional: tray applet & GUI manager for window managers or desktops without one
  services.blueman.enable = true;

}
