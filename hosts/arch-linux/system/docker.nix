{ username, lib, ... }:
{
  systemd.services.docker-setup = {
    enable = true;
    description = "Enable Docker and grant group access";
    wantedBy = [ "system-manager.target" ];
    after = [ "install-pacman-packages.service" ];
    serviceConfig.Type = "oneshot";
    script = ''
      set -eu
      export PATH="/usr/bin:/bin:$PATH"

      if ! /usr/bin/pacman -Q docker >/dev/null 2>&1; then
        echo "Docker package is not installed. Skipping setup."
        exit 0
      fi

      if ! /usr/bin/systemctl is-enabled docker.service >/dev/null 2>&1; then
        /usr/bin/systemctl enable docker.service
      fi

      if ! /usr/bin/systemctl is-active --quiet docker.service; then
        /usr/bin/systemctl start docker.service
      fi

      if ! /usr/bin/id -nG ${lib.escapeShellArg username} | /usr/bin/grep -qw docker; then
        /usr/bin/usermod -aG docker ${lib.escapeShellArg username}
        echo "Docker group added. Re-login required."
      fi
    '';
  };
}
