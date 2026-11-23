{config, lib, pkgs, inputs, ...}:

 let 
   #
     basic-utils = with pkgs; [
       rofi
       zathura
       fastfetch
       btop
       unzip
     ];
   # 
     some-utils = with pkgs; [
       upower
       powertop
       brightnessctl
     ];
   #
     extra-utils = with pkgs; [
       nwg-look
     ];
   #
     browsers = with pkgs; [
       google-chrome
     ];
   #
     ricing = with pkgs; [
       kitty
       noctalia
     ];
   #
     messaging = with pkgs; [
       vesktop
       telegram-desktop
     ];
   #
     player = with pkgs; [
       mpv
       ffmpeg
       yt-dlp
     ];
in

{
  
  programs.thunar.enable = true;

  environment.systemPackages = lib.flatten (with pkgs; [
    vim 
    wget
    basic-utils
    some-utils
    extra-utils
    ricing
    messaging
    player
    browsers
    inputs.zen-browser.packages.x86_64-linux.default
  ]
 );


  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
}
