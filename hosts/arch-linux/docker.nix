
{ config, lib, ... }:

let
  username = config.home.username;
in
{
  home.activation.setupDocker =
    lib.hm.dag.entryAfter [ "installPacmanPackages" ] ''
      if /usr/bin/pacman -Q docker >/dev/null 2>&1; then

        # Enable Docker at boot if necessary.
        if ! /usr/bin/systemctl is-enabled docker.service >/dev/null 2>&1; then
          $DRY_RUN_CMD /usr/bin/sudo /usr/bin/systemctl enable docker.service
        fi

        # Start Docker if it is not running.
        if ! /usr/bin/systemctl is-active --quiet docker.service; then
          $DRY_RUN_CMD /usr/bin/sudo /usr/bin/systemctl start docker.service
        fi

        # Add user to docker group if necessary.
        if ! /usr/bin/id -nG ${lib.escapeShellArg username} | /usr/bin/grep -qw docker; then
          $DRY_RUN_CMD /usr/bin/sudo /usr/bin/usermod -aG docker ${lib.escapeShellArg username}
          echo "Docker group added. Re-login required."
        fi

      else
        echo "Docker package is not installed. Skipping setup."
      fi
    '';
}
