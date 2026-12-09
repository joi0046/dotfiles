{ config, pkgs, ... }:

{
  imports = [
    ../hosts/arch-linux
    ../modules/shell
    ../apps/shell/starship
    ../apps/shell/fzf
    ../apps/shell/fastfetch
    ../apps/shell/eza
    ../apps/shell/bat
    ../apps/neovim
    ../apps/fcitx5
    ../apps/meltype
    ../apps/zen-browser
    ../apps/git
    ../modules/xdg
    ../apps/shell/nh
    ../modules/desktop
    ../modules/desktop/input_method
  ];

  home.username = "joi0046";
  home.homeDirectory = "/home/joi0046";
  home.stateVersion = "26.11";

  home.packages = [
  ];

  home.file = {
  };

  home.sessionVariables = {

  };

  programs.home-manager.enable = true;
}
