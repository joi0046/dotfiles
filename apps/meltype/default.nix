
{ inputs, ... }:

{
  imports = [
    inputs.nix-meltype.homeModules.default
  ];

  programs.meltype = {
    enable = true;

    framework.fcitx5 = {
      desktopWorkaround = "none";
    };
  };
}

