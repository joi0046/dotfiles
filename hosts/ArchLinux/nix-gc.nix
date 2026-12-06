{ config, pkgs, lib, ... }:

let
  keepGenerations = 7;

  gcScript = pkgs.writeShellScript "nix-gc" ''
    set -euo pipefail

    mapfile -t generations < <(
      ${config.programs.home-manager.path}/bin/home-manager generations |
        ${pkgs.gnused}/bin/sed -nE 's/.* id ([0-9]+) ->.*/\1/p'
    )

    oldGenerations=("''${generations[@]:${toString keepGenerations}}")

    if (( ''${#oldGenerations[@]} > 0 )); then
      ${config.programs.home-manager.path}/bin/home-manager remove-generations "''${oldGenerations[@]}"
    fi

    ${pkgs.nix}/bin/nix-collect-garbage
  '';
in
{
  systemd.user.services.nix-gc = {
    Unit = {
      Description = "Nix garbage collection";
    };

    Service = {
      Type = "oneshot";
      ExecStart = gcScript;
    };
  };

  systemd.user.timers.nix-gc = {
    Unit = {
      Description = "Weekly Nix garbage collection";
    };

    Timer = {
      OnCalendar = "weekly";
      Persistent = true;
    };

    Install = {
      WantedBy = [ "timers.target" ];
    };
  };
}
