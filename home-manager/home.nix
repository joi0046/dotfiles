{ ... }:

{
  imports = [
    ../modules/shell
    ../modules/xdg
    ../modules/desktop
    ../apps
  ];

  home.username = "joi0046";
  home.homeDirectory = "/home/joi0046";
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  systemd.user.sessionVariables = {
    PATH = "$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:$PATH";
  };
}
