{ username, homeDirectory, ... }:

{
  imports = [
    ../modules/shell
    ../modules/xdg
    ../modules/desktop
    ../apps
  ];

  home = {
    inherit username homeDirectory;
    stateVersion = "26.11";
  };

  programs.home-manager.enable = true;

  systemd.user.sessionVariables = {
    PATH = "$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:$PATH";
  };
}
