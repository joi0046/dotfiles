# apps/shell/nh/default.nix
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    nix-output-monitor
  ];

  programs.nh = {
    enable = true;
    flake = "/home/joi0046/work/dotfiles";

    clean = {
      enable = true;
      extraArgs = "--keep 7";
    };
  };
}

