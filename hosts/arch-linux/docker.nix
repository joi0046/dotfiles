{ config, lib, ... }:

let
  username = config.home.username;
in
{
  home.activation.setupDocker =
    lib.hm.dag.entryAfter [ "installPacmanPackages" ] ''
      if /usr/bin/pacman -Q docker >/dev/null 2>&1; then
        if ! /usr/bin/systemctl is-enabled docker.service >/dev/null 2>&1; then
          $DRY_RUN_CMD /usr/bin/sudo /usr/bin/systemctl enable --now docker.service
        fi

        if ! /usr/bin/id -nG ${lib.escapeShellArg username} | /usr/bin/grep -qw docker; then
          $DRY_RUN_CMD /usr/bin/sudo /usr/bin/usermod -aG docker ${lib.escapeShellArg username}
        fi
      fi
    '';
}

