{
  config,
  pkgs,
  ...
}: {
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
    ../apps/teams
    ../apps/nodejs
    ../apps/python/python3
    ../apps/python/pipx
    ../apps/zed
    ../apps/python/uv
    ../apps/gh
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

  # modules/shell/environment.nix などに追記

  systemd.user.sessionVariables = {
    PATH = "$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:$PATH";
  };
}
