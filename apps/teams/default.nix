# apps/teams/default.nix
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    teams-for-linux
  ];

  xdg.desktopEntries.teams-for-linux = {
    name = "Microsoft Teams for Linux";
    comment = "Unofficial Microsoft Teams client for Linux";
    exec = "zsh -l -c ${pkgs.teams-for-linux}/bin/teams-for-linux";
    icon = "teams-for-linux";
    categories = [ "Network" "InstantMessaging" "Chat" ];
    mimeType = [ "x-scheme-handler/msteams" ];
  };
}

