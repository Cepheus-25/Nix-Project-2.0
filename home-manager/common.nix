{ config, pkgs, ... }:
{  
  home.stateVersion = "26.11";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

home.packages =[
    pkgs.vivaldi
    pkgs.vivaldi-ffmpeg-codecs
    pkgs.kitty
    pkgs.kdePackages.dolphin
    pkgs.ranger
];
  qt.enable = true;
  programs.nixvim.enable = true;
}
