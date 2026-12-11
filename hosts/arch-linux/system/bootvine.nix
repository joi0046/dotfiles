{ ... }:
{
  systemd.services.bootvine-setup = {
    enable = true;
    description = "Enable bootvine services";
    wantedBy = [ "system-manager.target" ];
    after = [ "install-pacman-packages.service" ];
    serviceConfig.Type = "oneshot";
    script = ''
      set -eu
      export PATH="/usr/bin:/bin:$PATH"

      if ! /usr/bin/pacman -Q bootvine >/dev/null 2>&1; then
        echo "Bootvine is not installed. Skipping setup."
        exit 0
      fi

      for svc in bootvine.service bootvine-shutdown.service; do
        if ! /usr/bin/systemctl is-enabled "$svc" >/dev/null 2>&1; then
          /usr/bin/systemctl enable "$svc"
        fi
      done
    '';
  };
}
