{config, lib, pkgs, ...}:

 let 
   #
     basic-utils = with pkgs; [
       rofi
       zathura
       fastfetch
       unzip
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

  environment.systemPackages = lib.flatten (with pkgs; [
    vim 
    wget
    basic-utils
    ricing
    messaging
    player
  ]
 );


  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
}
