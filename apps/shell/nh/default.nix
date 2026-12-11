# apps/shell/nh/default.nix
{ pkgs, dotfilesDir, ... }:

{
  home.packages = with pkgs; [
    nix-output-monitor
  ];

  programs.nh = {
    enable = true;
    flake = dotfilesDir;

    clean = {
      enable = true;
      extraArgs = "--keep 7";
    };
  };
}

